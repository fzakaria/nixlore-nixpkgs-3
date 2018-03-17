From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] lib: add types-simple
Date: Sat, 17 Mar 2018 15:20:11 +0000
Message-ID: <37252.patch.b75602df6e3f@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/b75602df6e3f198e33c0cbbf1b263556e6807cfa
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A simple type system to check plain nix values.
Please see the module comments for further explanations.

Will be used to correct the buggy meta-field checks and help in sanity-checking
other parts of nixpkgs.
---
 lib/default.nix            |   3 +
 lib/tests/README.md        |  11 ++
 lib/tests/misc.nix         |   8 +-
 lib/tests/types-simple.nix | 130 +++++++++++++++
 lib/types-simple.nix       | 331 +++++++++++++++++++++++++++++++++++++
 5 files changed, 481 insertions(+), 2 deletions(-)
 create mode 100644 lib/tests/README.md
 create mode 100644 lib/tests/types-simple.nix
 create mode 100644 lib/types-simple.nix

diff --git a/lib/default.nix b/lib/default.nix
index cbe0a0ba21b5..79cb4f7492fe 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -31,6 +31,9 @@ let
     options = callLibs ./options.nix;
     types = callLibs ./types.nix;
 
+    # type checking plain nix values
+    types-simple = callLibs ./types-simple.nix;
+
     # constants
     licenses = callLibs ./licenses.nix;
     systems = callLibs ./systems;
diff --git a/lib/tests/README.md b/lib/tests/README.md
new file mode 100644
index 000000000000..538e679b1e96
--- /dev/null
+++ b/lib/tests/README.md
@@ -0,0 +1,11 @@
+# lib tests
+
+Here you can find tests for the library.
+
+* Tests for the module system are defined in `./modules.sh`.
+* Tests for most other library functions are defined in `./misc.sh`.
+
+You can build everything by running `nix build -f ./release.nix`, though calling
+test suites directly is considerably faster. Consult the files listed above to
+find out how to do that.
+
diff --git a/lib/tests/misc.nix b/lib/tests/misc.nix
index e10aea48e48e..a889eda8c63f 100644
--- a/lib/tests/misc.nix
+++ b/lib/tests/misc.nix
@@ -3,7 +3,11 @@
 # if the resulting list is empty, all tests passed
 with import ../default.nix;
 
-runTests {
+# types-simple tests
+import ./types-simple.nix
+
+# misc tests
+++ (runTests {
 
 
 # TRIVIAL
@@ -360,4 +364,4 @@ runTests {
     expected = true;
   };
 
-}
+})
diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
new file mode 100644
index 000000000000..4cd536cb14a2
--- /dev/null
+++ b/lib/tests/types-simple.nix
@@ -0,0 +1,130 @@
+# tests for /lib/types-simple
+let lib = import ../default.nix;
+in with lib.types-simple;
+
+let
+
+  # Generate a type checker error.
+  # expectedType is the type expected at that position
+  # val is the value that was badly typed
+  err = expectedType: val: {
+    inherit val;
+    should = expectedType.description;
+  };
+  # a successful type check
+  ok = {};
+
+  # Test the checkType function results.
+  # type is the type to check for
+  # val is the value that should be of type type
+  # result is the expected checkType result
+  test = type: val: result: {
+    expr = checkType type val;
+    expected = result;
+  };
+
+  # TODO test the return type of checkType to be
+  # nested attrs (product { should = string; val = any; })
+
+in lib.runTests {
+
+  testVoid = test void 23 (err void 23);
+
+  testAnyInt = test any 42 ok;
+  testAnyString = test any "foo" ok;
+  testAnyList = test any [ 3 "45" { dont = "do this"; } "ever" ] ok;
+
+  testUnitOk = test unit {} ok;
+  testUnitFoo = test unit "foo" (err unit "foo");
+
+  testBoolOk = test bool true ok;
+  testBoolFoo = test bool 23 (err bool 23);
+
+  testStringOk = test string "foo" ok;
+  testStringFoo = test string false (err string false);
+
+  testIntOk = test int 42 ok;
+  testIntFoo = test int {} (err int {});
+
+  testFloatOk = test float 3.14 ok;
+  testFloatOkStrange = test float 23. ok;
+  testFloatNotInt = test float 23 (err float 23);
+  testFloatFoo = test float [ "nope" ] (err float [ "nope" ]);
+
+  testListEmpty = test (list void) [] ok;
+  testListIntOk = test (list int) [ 1 2 3 ] ok;
+  testListPosFoo = test (list int) [ 1 "ahh" 3 true ] {
+    "1" = (err int "ahh");
+    "3" = (err int true);
+  };
+  testListOfListUnitOk = test (list (list unit)) [ [] [{}] [{} {} {}] ] ok;
+  testListOfListUnitFoo = test (list (list unit)) [ {} [ {} "ups" ] [[]] ] {
+    "0" = err (list unit) {};
+    "1"."1" = err unit "ups";
+    "2"."0" = err unit [];
+   };
+
+  testAttrsEmpty = test (attrs void) {} ok;
+  testAttrsIntOk = test (attrs int) { foo = 1; bar = 2; } ok;
+  testAttrsIntListFoo = test (attrs int) [] (err (attrs int) []);
+  testAttrsIntFoo = test (attrs int) { foo.bar = 1; baz = 2; quux = true; } {
+    foo = err int { bar = 1; };
+    quux = err int true;
+  };
+  testAttrsOfAttrsOk = test (attrs (attrs unit)) { foo.bar = {}; baz.quux = {}; } ok;
+  testAttrsOfAttrsEmptyOk = test (attrs (attrs unit)) {} ok;
+  testAttrsOfAttrsFoo = test (attrs (attrs unit)) { a = []; b.c.d.e = false; } {
+    a = err (attrs unit) [];
+    b.c = err unit { d.e = false; };
+  };
+
+  testListOfAttrsOk1 = test (list (attrs unit)) [] ok;
+  testListOfAttrsOk2 = test (list (attrs unit)) [ { a = {}; } { b = {}; } ] ok;
+  testListOfAttrsFoo = test (list (attrs unit))
+    [ 42 { a = {}; b.c.d = "x"; } { x = []; } {} ]
+    {
+      "0" = err (attrs unit) 42;
+      "1".b = err unit { c.d = "x"; };
+      "2".x = err unit [];
+    };
+
+  testProductOk = test (product { name = string; age = int; })
+    { name = "hans"; age = 42; } ok;
+  testProductWrongTypes = test (product { name = string; age = int; })
+    { name = true; age = 23.5; }
+    {
+      name = err string true;
+      age = err int 23.5;
+    };
+  testProductWrongField = test (product { foo = bool; })
+    { bar = "foo"; }
+    (err (product { foo = bool; }) { bar = "foo"; });
+  testProductTooManyFields = test (product { a = int; b = int; })
+    { a = 1; b = 2; c = "hello"; }
+    (err (product { a = int; b = int; }) { a = 1; b = 2; c = "hello"; });
+  testProductEmptyOk = test (product {}) {} ok;
+  testProductEmptyFoo = test (product {}) { name = "hans"; }
+    (err (product {}) { name = "hans"; });
+
+  testSumLeftOk = test (sum { left = string; right = unit; })
+    { left = "errör!"; } ok;
+  testSumRightOk = test (sum { left = string; right = unit; })
+    { right = {}; } ok;
+  testSumWrongField = test (sum { a = int; b = bool; })
+    { c = "ups"; }
+    (err (sum { a = int; b = bool; }) { c = "ups"; });
+  testSumIsNotUnion = test (sum { a = string; b = int; })
+    42
+    (err (sum { a = string; b = int; }) 42);
+  testSumTooManyFields = test (sum { a = int; b = unit; })
+    { a = 21; b = {}; }
+    (err (sum { a = int; b = unit; }) { a = 21; b = {}; });
+
+  testUnionOk1 = test (union [ int string (list unit) ]) 23 ok;
+  testUnionOk2 = test (union [ int string (list unit) ]) "foo" ok;
+  testUnionOk3 = test (union [ int string (list unit) ]) [{}{}] ok;
+  testUnionWrongType = test (union [ int string ]) true
+    (err (union [ int string ]) true);
+  testUnionOne = test (union [ int ]) 23 ok;
+
+}
diff --git a/lib/types-simple.nix b/lib/types-simple.nix
new file mode 100644
index 000000000000..0cc663a040f1
--- /dev/null
+++ b/lib/types-simple.nix
@@ -0,0 +1,331 @@
+# A simple type system to check plain nix values
+# and get detailed error messages on type mismatch.
+#
+# Contains support for
+# scalars (simple values)
+# recursive types (lists of t and attrs of t)
+# products (attribute sets with named fields)
+# sums (tagged unions where you can match on the different cases)
+# unions (untagged unions of the specified types)
+# We can’t type functions (lambda expressions). Maybe in the future.
+#
+# What is the difference to `./types.nix`? / Why another type system?
+#
+# `./types.nix` is deeply entangled with the module system,
+# in order to use it on plain nix values, you have to invoke the
+# module system, which is pretty heavyweight and hard/verbose to do.
+# Contrary to popular opinion, the `check` functions on module types
+# does *not* do a recursive check for complex types/values.
+# Plus, it is not possible to catch a type error, since the module
+# system always instantly aborts nix evaluation on type error.
+# The `checkType` function in this module returns a detailed,
+# structured # error for each part of the substructure that
+# does not match the given expected type.
+# Concerning expressibility, an attrset with fixed fields can
+# be given as easy as `product { field1 = type; … }`, whereas
+# in `./types.nix` you need to use the complictated `submodule`
+# mechanism. We also support tagged unions (`./types.nix` does not)
+# and untagged unions of an arbitrary set of types (can be emulated
+# with nested `either`s in `./types.nix`).
+#
+# In short: if you want to check a module option, use `./types.nix`.
+# If you want to check a plain (possibly complex) nix value,
+# use this module.
+#
+# The main function is `checkType`.
+# Tests can be found in './tests/types-simple.nix`.
+
+{ lib }:
+let
+
+  # The type functor.
+  # t is the recursion “not yet inserted”.
+  #
+  # data Type t
+  #   = Scalar
+  #   | Recursive (Rec t)
+  #   | Sum (Map String t)
+  #   | Product (Map String t)
+  #   | Union (List t)
+  #  deriving (Functor)
+  #
+  # Fix Type is every t replaced with Type, recursively.
+
+  # The alternatives above are tagged manually, by this variant enum:
+  variants = {
+    scalar = 0;
+    recursive = 1;
+    sum = 2;
+    product = 3;
+    # TODO: it feels like union (or sum or product) is not axiomatic
+    union = 4;
+  };
+
+  ## -- HELPERS --
+
+  unimplemented = abort "unimplemented";
+  unreachable = abort "should not be reached";
+
+  # Functor instance of Type
+  # fmap :: (a -> b) -> (Type a) -> (Type b)
+  fmap = f: t:
+         if t.variant == variants.scalar    then t
+    else if t.variant == variants.recursive then
+      t // { nested = f t.nested; }
+    else if t.variant == variants.sum       then
+      t // { alts   = lib.mapAttrs (lib.const f) t.alts; }
+    else if t.variant == variants.product   then
+      t // { fields = lib.mapAttrs (lib.const f) t.fields; }
+    else if t.variant == variants.union     then
+      t // { altList = map f t.altList; }
+    else unreachable;
+
+  # cata :: (Type a -> a) -> Fix Type -> a
+  # collapses the structure Fix Type (nested types) into an a,
+  # by collapsing one layer at a time with the function (/algebra)
+  # alg :: (Type a -> a)
+  cata = alg: t: alg (fmap (cata alg) t);
+
+
+  ## -- MAIN --
+
+  # Main type checking function.
+  # Example:
+  # > checkType (list string) [ "foo" "bar" ]
+  # { }
+  # > checkType (list string) [ "foo" 42 ]
+  # { "1" = { should = "string"; val = 42; }; }
+  #
+  # checkType :: Fix Type -> Value -> (Nested Attrs) Errors
+  #
+  # where { } means no error
+  # or { should : String, val : Value } for a type mismatch.
+  checkType =
+    let
+      # filters out non-error messages
+      mapAndFilter = f: vals:
+        lib.filterAttrs (_: v: v != {}) (lib.mapAttrs f vals);
+      # alg :: Type (Value -> Errors) -> (Value -> Errors)
+      alg = t: v:
+            # TODO: some errors should throw some more context.
+            # e.g. putting more than one field in a sum value.
+            if !(t.check v) then { should = t.description; val = v; }
+        else if t.variant == variants.scalar    then {}
+        else if t.variant == variants.recursive then
+          mapAndFilter (_: el: t.nested el) (t.each v)
+        else if t.variant == variants.sum       then
+              # we already tested length == 1 in .check
+          let alt = builtins.head (builtins.attrNames v);
+          in t.alts.${alt} v.${alt}
+        else if t.variant == variants.product   then
+          mapAndFilter (n: f: f v.${n}) t.fields
+        else if t.variant == variants.union     then
+          # unions are awkward, the type checker can’t do much here
+          if lib.all (res: res != {}) (map (f: f v) t.altList)
+          then { should = t.description; val = v; }
+          else {}
+        else unreachable;
+    in t: v: cata alg t v;
+
+
+  ## -- TYPE SETUP STUFF --
+
+  mkBaseType = {
+    # the type description
+    description,
+    # a function to check the outermost type, given a value (Val -> Bool)
+    # TODO: this is value-specific, maybe this should be inside the type checker
+    # logic instead of the type definiton? There’s some repetition.
+    check,
+    # the variant of this type
+    variant,
+    # extra fields belonging to the variant
+    extraFields
+  }: { inherit description check variant; } // extraFields;
+
+  mkScalar = { description, check }: mkBaseType {
+    inherit description check;
+    variant = variants.scalar;
+    extraFields = {};
+  };
+
+  mkRecursive = { description, check,
+    # return all children for a value of this type T t,
+    # give each child (of type t) a displayable name.
+    # (T -> Map Name t)
+    each,
+    # The nested value t of the type functor
+    nested
+  }: mkBaseType {
+    inherit description check;
+    variant = variants.recursive;
+    extraFields = { inherit each nested; };
+  };
+
+
+  ## -- TYPES --
+
+  # the type with no inhabitants (kind of useless …)
+  void = mkScalar {
+    description = "void";
+    # there are no values of type void
+    check = lib.const false;
+  };
+
+  # the any type, every value is an inhabitant
+  # tt basically turns of the type system, use with care
+  any = mkScalar {
+    description = "any type";
+    check = lib.const true;
+  };
+
+  # the type with exactly one inhabitant
+  unit = mkScalar {
+    description = "unit";
+    # there is exactly one unit value, we represent it with {};
+    check = v: v == {};
+  };
+
+  # the type with two inhabitants
+  bool = mkScalar {
+    description = "boolean";
+    check = builtins.isBool;
+  };
+
+  # a nix string
+  string = mkScalar {
+    description = "string";
+    check = builtins.isString;
+  };
+
+  # a signed nix integer
+  int = mkScalar {
+    description = "integer";
+    check = builtins.isInt;
+  };
+
+  # a nix floating point number
+  float = mkScalar {
+    description = "float";
+    check = builtins.isFloat;
+  };
+
+  # helper for descriptions of recursive types
+  # TODO: descriptions need to assume t is a type,
+  # which is only true for Fix Type. How to make nice?
+  describe = t: t.description or "<non-type>";
+
+  # list with children of type t
+  # list bool: [ true false false ]
+  # list (attrs unit):
+  #   [ { a = {}; } { b = {}; } ]
+  #   []
+  list = t: mkRecursive {
+    description = "list of ${describe t}";
+    check = builtins.isList;
+    # each child gets named by its index
+    each = l: builtins.listToAttrs
+      (lib.imap0 (i: v: lib.nameValuePair (toString i) v) l);
+    nested = t;
+  };
+
+  # attrset with children of type t
+  # attrs int: { foo = 23; bar = 42; }
+  # attrs (attrs string):
+  #  { foo.bar = "hello"; baz.quux = "x"; }
+  #  { x = { y = "wow"; }; }
+  attrs = t: mkRecursive {
+    description = "attrset of ${describe t}";
+    check = builtins.isAttrs;
+    each = lib.id;
+    nested = t;
+  };
+
+  # product type with fields of the specified types
+  # product { x = int; y = unit; }:
+  #   { x = 23; y = {}; }
+  #   { x = 42; y = {}; }
+  # product {}: <- yeah, that’s isomorphic to unit
+  #   { }
+  # product { foo = void; }:
+  #   just kidding. :)
+  product = fields: mkBaseType {
+    description = "{ " +
+      lib.concatStringsSep ", "
+        (lib.mapAttrsToList (n: t: "${n}: ${describe t}") fields)
+      + " }";
+    check = v: builtins.isAttrs v
+      # all fields have to be given by the value
+      && builtins.attrNames fields == builtins.attrNames v;
+    variant = variants.product;
+    extraFields = {
+      inherit fields;
+    };
+  };
+
+  # sum type with alternatives of the specified types
+  # sum { left = string; right = bool; }:
+  #   { left = "work it"; }
+  #   { right = false; }
+  # sum { true = unit; false = unit; } <- that’s isomorphic to bool
+  #   { true = {}; }
+  #   { false = {}; }
+  # sum { X = product { name = string; age = int; }; Y = list unit; }
+  #   { X = { name = "peter shaw"; age = 22; }; }
+  #   { Y = [ {} {} {} {} {} {} {} {} ]; }
+  sum = alts: assert alts != {}; mkBaseType {
+    description = "< " +
+      lib.concatStringsSep " | "
+        (lib.mapAttrsToList (n: t: "${n}: ${describe t}") alts)
+      + " >";
+    check = v:
+      let alt = builtins.attrNames v;
+      in builtins.isAttrs v
+      # exactly one of the alts has to be used by the value
+      && builtins.length alt == 1
+      && alts ? ${lib.head alt};
+    variant = variants.sum;
+    extraFields = {
+      inherit alts;
+    };
+  };
+
+  # untagged union type
+  # ATTENTION: this leads to *bad* type checker errors in practice,
+  # you also can’t do pattern matching; use sum if possible.
+  # union [ bool int ]
+  #   3
+  #   true
+  # list (union [ int string ])
+  #   [ "foo" 34 "bar" ]
+  # please don’t use this.
+  union = altList: assert altList != []; mkBaseType {
+    description = "one of [ "
+      + lib.concatMapStringsSep ", " describe altList
+      + " ]";
+    check = v: lib.any (t: t.check v) altList;
+    variant = variants.union;
+    extraFields = {
+      inherit altList;
+    };
+  };
+
+  # TODO: should scalars be allowed as nest types?
+  # TODO: how to implement?
+  # nested = nest: t: mkBaseType {
+  #   description = "nested ${describe nest} of ${describe t}";
+  #   check = nest.check ;
+  #   variant = nest.variant;
+  #   extraFields = {
+
+
+in {
+  # The type of nix types, as non-recursive functor.
+  # fmap and cata are specialized to Type.
+  Type = { inherit variants fmap cata; };
+  # Constructor functions for types.
+  # Their internal structure/fields are an *implementation detail*.
+  inherit void any unit bool string int float list attrs product sum union;
+  # Type checking.
+  inherit checkType;
+}
