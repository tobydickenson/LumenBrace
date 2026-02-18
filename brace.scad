
y_brace = true;

{}

$fn = 60;

h = 111 + (y_brace?20:0);
e = 0.1;

difference() {
    union() {

        // boss for clamping onto the extrusion
        linear_extrude(6)
        offset(2) offset(-2)
        translate([-10,-10,0])
        square([30,20]);

        // a triangular plate from the boss to the feet
        linear_extrude(4)
        offset(2) offset(-2)
        hull() {
            // join onto the extrusion boss
            translate([-10,-5,0])
            square([30,5]);

            // join onto the feet
            translate([0,-h,0])
            translate([-10,0,0])
            square([100,20]);
        }

        // bottom of the feet
        linear_extrude(20)
        translate([0,-h,0])
        union() {
            translate([-10,0,0])
            square([20,6]);

            translate([70,0,0])
            square([20,6]);
        }

        // tranguler plates around the feet
        for(x=[-7,10,73,90])
        translate([x,-h,0])
        rotate(-90,[0,1,0])
        linear_extrude(3)
        polygon([
            [0,0],
            [20,0],
            [20,6],
            [4,20]
            ]);
    }

    // cut out the middle of the plate
    translate([0,0,-e])
    linear_extrude(20)
    hull() {
        translate([15,-40,0])
        circle(5);

        translate([15,10-h,0])
        circle(5);

        translate([65,10-h,0])
        circle(5);
    }

    translate([0,0,-e])
    linear_extrude(20) {
        for(x=[-2,12])
        hull() {
            translate([x,0.5,0])
            circle(2.2);
            translate([x,-0.5,0])
            circle(2.2);
        }
    }

    for(x=[0,80])
    translate([x,0.5-h,12])
    rotate(-90,[1,0,0])
    screw_hole();

}


module screw_hole() {

    // screw shaft
    translate([0,0,-20])
    linear_extrude(50)
    circle(4.0/2);

    // screwdriver shaft and countersunk taper
    hull()
    {
        translate([0,0,3])
        linear_extrude(1)
        circle(4.0/2);

        translate([0,0,5])
        linear_extrude(50)
        circle(8/2);
    }

    // recess for screw debris
    translate([0,0,-20])
    linear_extrude(20)
    circle(8/2);
}
