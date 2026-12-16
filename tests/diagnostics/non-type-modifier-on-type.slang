// A declaration modifier written where the parser expects a type, such as
// `override` after `property`, is reported as an ordinary error rather than
// an internal compiler error.

//DIAGNOSTIC_TEST:SIMPLE(diag=CHECK):

interface IFoo
{
    property float3 X { get; }
}

struct Foo : IFoo
{
    property override float3 X { get; }
//CHECK:     ^^^^^^^^ modifier not allowed
//CHECK:     ^^^^^^^^ modifier 'override' is not allowed here.

    property Y : override float3 { get { return 0; } }
//CHECK:         ^^^^^^^^ modifier not allowed
//CHECK:         ^^^^^^^^ modifier 'override' is not allowed here.
}

void f()
{
    let a : override int = 0;
//CHECK:    ^^^^^^^^ modifier not allowed
//CHECK:    ^^^^^^^^ modifier 'override' is not allowed here.

    vector<override float, 3> b = 0;
//CHECK:   ^^^^^^^^ modifier not allowed
//CHECK:   ^^^^^^^^ modifier 'override' is not allowed here.

    // A `layout(...)` group is reported once, at the `layout` keyword.
    let c : layout(rgba8) int = 0;
//CHECK:    ^^^^^^ modifier not allowed
//CHECK:    ^^^^^^ modifier 'layout' is not allowed here.
}
