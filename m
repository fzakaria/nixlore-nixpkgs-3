From: "Profpatsch" <mail@profpatsch.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/14] lib/types-simple: remove defaults & small improvement
Date: Sat, 17 Mar 2018 15:20:16 +0000
Message-ID: <37252.patch.eefcd0990c42@nixpkgs.nixlore.dev>
In-Reply-To: <37252@nixpkgs.nixlore.dev>
References: <37252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37252/commits/eefcd0990c4235f2b9796802d23089c82821b512
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`defaults` originally only was a crutch to make products accept optional
attributes shallowly, but that has been replaced by `productOpt`, so we don’t
need it anymore.

Also a few other changes based on input by @aszlig.
---
 lib/tests/types-simple.nix | 19 -----------------
 lib/types-simple.nix       | 43 ++------------------------------------
 2 files changed, 2 insertions(+), 60 deletions(-)

diff --git a/lib/tests/types-simple.nix b/lib/tests/types-simple.nix
index b19feee681e4..51ec0a1dc708 100644
--- a/lib/tests/types-simple.nix
+++ b/lib/tests/types-simple.nix
@@ -152,23 +152,4 @@ in lib.runTests {
   testUnionSimilar = test (union [ (list string) (attrs string) ])
     { foo = "string"; } ok;
 
-
-  testDefaultsUnit = testDef unit {};
-  testDefaultsBool = testDef bool false;
-  testDefaultsString = testDef string "";
-  testDefaultsInt = testDef int 0;
-  testDefaultsFloat = testDef float 0.0;
-  testDefaultsList1 = testDef (list void) [];
-  testDefaultsList2 = testDef (list (list void)) [];
-  testDefaultsAttrs1 = testDef (attrs void) {};
-  testDefaultsAttrs2 = testDef (attrs (attrs void)) {};
-  testDefaultsProductEmpty = testDef (product {}) {};
-  testDefaultsProduct = testDef
-    (product { a = int; b = bool; })
-    { a = 0; b = false; };
-  testDefaultsSum = testDef
-    (sum { a = int; b = bool; })
-    { a = 0; }; # depends on sorting of attrNames
-  testDefaultsUnion = testDef (union [ int bool ]) 0;
-
 }
diff --git a/lib/types-simple.nix b/lib/types-simple.nix
index bf8d73a3cb4a..10ab2c8098bf 100644
--- a/lib/types-simple.nix
+++ b/lib/types-simple.nix
@@ -63,7 +63,6 @@ let
 
   ## -- HELPERS --
 
-  unimplemented = abort "unimplemented";
   unreachable = abort "should not be reached";
 
   # Functor instance of Type
@@ -389,53 +388,15 @@ let
   # TODO: pattern match function
   # match =
 
-  # Default values for some types, chosen pretty arbitrarily.
-  # Can be used to populate products which might have less fields
-  # than originally specified:
-  # let t = product { foo : string, bar = product { baz = int; }; }
-  #     def = defaults t; # { foo = ""; bar.baz = 0; };
-  #     val = { foo = "hello"; };
-  # in checkType t (defaults t // val)
-  # or even recursiveUpdate if you want to be naughty.
-  # Hint: It’s probably better to use `productOpt` instead,
-  #       but more power to the people.
-  defaults = t:
-    let
-      defs = {
-        # void = haha, right
-        # any = better not
-        unit = {};
-        bool = false;
-        string = "";
-        int = 0;
-        float = 0.0;
-        list = [];
-        attrs = {};
-        # product generates the default for each of its required fields
-        product = lib.mapAttrs (lib.const defaults) t.req;
-        # sum and union those are *really* arbitrary,
-        # they just generate the default of their first alt
-        sum =
-          let first = builtins.head (builtins.attrNames t.alts);
-          in { ${first} = defaults t.alts.${first}; };
-        union =
-          let first = builtins.head t.altList;
-          in defaults first;
-      };
-    in if defs ? ${t.name}
-       then defs.${t.name}
-       else abort "types-simple: no default value for type ${describe t} defined";
-
   # Feed it the output of checkType (after testing for success (== {})
   # and it returns a more or less pretty string of errors.
   prettyPrintErrors =
     let
-      join = lib.foldl lib.concat [];
       isLeaf = v: {} == checkType (product { should = string; val = any; }) v;
       recurse = path: errs:
         if isLeaf errs
         then [{ inherit path; inherit (errs) should val; }]
-        else join (lib.mapAttrsToList
+        else builtins.concatLists (lib.mapAttrsToList
           (p: errs': recurse (path ++ [p]) errs') errs);
       pretty = { path, should, val }:
         "${lib.concatStringsSep "." path} should be: ${
@@ -453,5 +414,5 @@ in {
   # Type checking.
   inherit checkType;
   # Functions.
-  inherit defaults prettyPrintErrors;
+  inherit prettyPrintErrors;
 }
