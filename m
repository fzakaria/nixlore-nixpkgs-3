From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] lib: Create notion of extensibleAttrset
Date: Thu, 29 Nov 2018 06:14:21 +0000
Message-ID: <51213.patch.4b3b94512d58@nixpkgs.nixlore.dev>
In-Reply-To: <51213@nixpkgs.nixlore.dev>
References: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213/commits/4b3b94512d58dab1c435b8a3a96f65f082dab40b
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These automatically compose in overlays, giving us the best of both
worlds between nested fixed points and a single outer fixed point.
---
 lib/customisation.nix |   4 +-
 lib/default.nix       |   5 +-
 lib/fixed-points.nix  |  61 ------------------------
 lib/monoid.nix        |   2 +
 lib/overrides.nix     | 107 ++++++++++++++++++++++++++++++++++++++++++
 5 files changed, 114 insertions(+), 65 deletions(-)
 create mode 100644 lib/overrides.nix

diff --git a/lib/customisation.nix b/lib/customisation.nix
index 68062dd0daf0..4436c9a5776f 100644
--- a/lib/customisation.nix
+++ b/lib/customisation.nix
@@ -197,8 +197,8 @@ rec {
           callPackage = self.newScope {};
           overrideScope = g: lib.warn
             "`overrideScope` (from `lib.makeScope`) is deprecated. Do `overrideScope' (self: super: { … })` instead of `overrideScope (super: self: { … })`. All other overrides have the parameters in that order, including other definitions of `overrideScope`. This was the only definition violating the pattern."
-            (makeScope newScope (lib.fixedPoints.extends (lib.flip g) f));
-          overrideScope' = g: makeScope newScope (lib.fixedPoints.extends g f);
+            (makeScope newScope (lib.overrides.extends (lib.flip g) f));
+          overrideScope' = g: makeScope newScope (lib.overrides.extends g f);
           packages = f;
         };
     in self;
diff --git a/lib/default.nix b/lib/default.nix
index 76dacdff8953..ce419c29b0f3 100644
--- a/lib/default.nix
+++ b/lib/default.nix
@@ -22,6 +22,7 @@ let
     strings = callLibs ./strings.nix;
     stringsWithDeps = callLibs ./strings-with-deps.nix;
     monoid = callLibs ./monoid.nix;
+    overrides = callLibs ./overrides.nix;
 
     # packaging
     customisation = callLibs ./customisation.nix;
@@ -63,8 +64,7 @@ let
       boolToString mergeAttrs flip mapNullable inNixShell min max
       importJSON warn info nixpkgsVersion version mod compare
       splitByAndCompare functionArgs setFunctionArgs isFunction;
-    inherit (fixedPoints) fix fix' extends composeExtensions
-      makeExtensible;
+    inherit (fixedPoints) fix fix';
     inherit (attrsets) attrByPath hasAttrByPath setAttrByPath
       getAttrFromPath attrVals attrValues catAttrs filterAttrs
       filterAttrsRecursive foldAttrs collect nameValuePair mapAttrs
@@ -92,6 +92,7 @@ let
       toInt readPathsFromFile fileContents;
     inherit (stringsWithDeps) textClosureList textClosureMap
       noDepEntry fullDepEntry packEntry stringAfter;
+    inherit (overrides) extends composeExtensions makeExtensible;
     inherit (customisation) overrideDerivation makeOverridable
       callPackageWith callPackagesWith extendDerivation hydraJob
       makeScope;
diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
index 9bc2f9b371c8..5225618d812b 100644
--- a/lib/fixed-points.nix
+++ b/lib/fixed-points.nix
@@ -23,65 +23,4 @@ rec {
   # implement deep overriding. See pkgs/development/haskell-modules/default.nix
   # for a concrete example.
   fix' = f: let x = f x // { __unfix__ = f; }; in x;
-
-  # Modify the contents of an explicitly recursive attribute set in a way that
-  # honors `self`-references. This is accomplished with a function
-  #
-  #     g = self: super: { foo = super.foo + " + "; }
-  #
-  # that has access to the unmodified input (`super`) as well as the final
-  # non-recursive representation of the attribute set (`self`). `extends`
-  # differs from the native `//` operator insofar as that it's applied *before*
-  # references to `self` are resolved:
-  #
-  #     nix-repl> fix (extends g f)
-  #     { bar = "bar"; foo = "foo + "; foobar = "foo + bar"; }
-  #
-  # The name of the function is inspired by object-oriented inheritance, i.e.
-  # think of it as an infix operator `g extends f` that mimics the syntax from
-  # Java. It may seem counter-intuitive to have the "base class" as the second
-  # argument, but it's nice this way if several uses of `extends` are cascaded.
-  #
-  # To get a better understanding how `extends` turns a function with a fix
-  # point (the package set we start with) into a new function with a different fix
-  # point (the desired packages set) lets just see, how `extends g f`
-  # unfolds with `g` and `f` defined above:
-  #
-  # extends g f = self: let super = f self; in super // g self super;
-  #             = self: let super = { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; }; in super // g self super
-  #             = self: { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; } // g self { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; }
-  #             = self: { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; } // { foo = "foo" + " + "; }
-  #             = self: { foo = "foo + "; bar = "bar"; foobar = self.foo + self.bar; }
-  #
-  extends = f: rattrs: self: let super = rattrs self; in super // f self super;
-
-  # Compose two extending functions of the type expected by 'extends'
-  # into one where changes made in the first are available in the
-  # 'super' of the second
-  composeExtensions =
-    f: g: self: super:
-      let fApplied = f self super;
-          super' = super // fApplied;
-      in fApplied // g self super';
-
-  # Create an overridable, recursive attribute set. For example:
-  #
-  #     nix-repl> obj = makeExtensible (self: { })
-  #
-  #     nix-repl> obj
-  #     { __unfix__ = «lambda»; extend = «lambda»; }
-  #
-  #     nix-repl> obj = obj.extend (self: super: { foo = "foo"; })
-  #
-  #     nix-repl> obj
-  #     { __unfix__ = «lambda»; extend = «lambda»; foo = "foo"; }
-  #
-  #     nix-repl> obj = obj.extend (self: super: { foo = super.foo + " + "; bar = "bar"; foobar = self.foo + self.bar; })
-  #
-  #     nix-repl> obj
-  #     { __unfix__ = «lambda»; bar = "bar"; extend = «lambda»; foo = "foo + "; foobar = "foo + bar"; }
-  makeExtensible = rattrs:
-    fix' rattrs // {
-      extend = f: makeExtensible (extends f rattrs);
-   };
 }
diff --git a/lib/monoid.nix b/lib/monoid.nix
index cb1d499fe70a..d6965a4afb7e 100644
--- a/lib/monoid.nix
+++ b/lib/monoid.nix
@@ -14,6 +14,8 @@
     append = lib.trivial.mergeAttrs;
   };
 
+  inherit (lib.overrides) monoidalExtension attrsetDeep extensibleAttrset;
+
   # Monoidally left-fold a list. The monoid's `append` and `identity` become the
   # other arguments besides the list to the `foldl`.
   fold = { identity, append, ... }: lib.foldl append identity;
diff --git a/lib/overrides.nix b/lib/overrides.nix
new file mode 100644
index 000000000000..41893e044690
--- /dev/null
+++ b/lib/overrides.nix
@@ -0,0 +1,107 @@
+{ lib }:
+
+# Overlays, overrides, and other mechanisms for extensiblilty.
+
+let brand = "extensible-attrset"; in
+
+rec {
+  #
+  monoidalExtension = { append, identity }: {
+    identity = _: _: identity;
+    append = f: g: self: super:
+      let fApplied = f self super;
+        super' = append super fApplied;
+      in append fApplied (g self super');
+  };
+
+  #
+  fixMondoidalExtension = { append, identity }:
+    override: lib.fix (self: override self identity);
+
+  #
+  extendMonoidal = { append, identity }:
+    f: rattrs: self: let super = rattrs self; in append super (f self super);
+
+  # TODO need builtin to speed this up
+  mergeExtensibleRecursive = lib.zipAttrsWith (n: vs:
+    if builtins.length vs > 1 && lib.all (a: (a.type or "") == brand) vs
+      then lib.monoid.fold extensibleAttrset vs
+      else lib.last vs);
+
+  #
+  attrsetDeep = {
+    identity = {};
+    append = old: new: mergeExtensibleRecursive [old new];
+  };
+
+  #
+  extensibleAttrset = {
+    identity = { __override__ = self: super: {}; };
+    append = old: new: makeExtensibleAttrset
+      (composeExtensions old.__override__ new.__override__);
+  };
+
+  makeExtensibleAttrset = __override__:
+    fixMondoidalExtension attrsetDeep __override__ // {
+      type = brand;
+      inherit __override__;
+    };
+
+  # Modify the contents of an explicitly recursive attribute set in a way that
+  # honors `self`-references. This is accomplished with a function
+  #
+  #     g = self: super: { foo = super.foo + " + "; }
+  #
+  # that has access to the unmodified input (`super`) as well as the final
+  # non-recursive representation of the attribute set (`self`). `extends`
+  # differs from the native `//` operator insofar as that it's applied *before*
+  # references to `self` are resolved:
+  #
+  #     nix-repl> fix (extends g f)
+  #     { bar = "bar"; foo = "foo + "; foobar = "foo + bar"; }
+  #
+  # The name of the function is inspired by object-oriented inheritance, i.e.
+  # think of it as an infix operator `g extends f` that mimics the syntax from
+  # Java. It may seem counter-intuitive to have the "base class" as the second
+  # argument, but it's nice this way if several uses of `extends` are cascaded.
+  #
+  # To get a better understanding how `extends` turns a function with a fix
+  # point (the package set we start with) into a new function with a different fix
+  # point (the desired packages set) lets just see, how `extends g f`
+  # unfolds with `g` and `f` defined above:
+  #
+  # extends g f = self: let super = f self; in super // g self super;
+  #             = self: let super = { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; }; in super // g self super
+  #             = self: { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; } // g self { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; }
+  #             = self: { foo = "foo"; bar = "bar"; foobar = self.foo + self.bar; } // { foo = "foo" + " + "; }
+  #             = self: { foo = "foo + "; bar = "bar"; foobar = self.foo + self.bar; }
+  #
+  extends = extendMonoidal lib.monoid.attrsetDeep;
+
+  # Compose two extending functions of the type expected by 'extends'
+  # into one where changes made in the first are available in the
+  # 'super' of the second
+  composeExtensions = (monoidalExtension lib.monoid.attrsetDeep).append;
+
+  # Create an overridable, recursive attribute set. For example:
+  #
+  #     nix-repl> obj = makeExtensible (self: { })
+  #
+  #     nix-repl> obj
+  #     { __unfix__ = «lambda»; extend = «lambda»; }
+  #
+  #     nix-repl> obj = obj.extend (self: super: { foo = "foo"; })
+  #
+  #     nix-repl> obj
+  #     { __unfix__ = «lambda»; extend = «lambda»; foo = "foo"; }
+  #
+  #     nix-repl> obj = obj.extend (self: super: { foo = super.foo + " + "; bar = "bar"; foobar = self.foo + self.bar; })
+  #
+  #     nix-repl> obj
+  #     { __unfix__ = «lambda»; bar = "bar"; extend = «lambda»; foo = "foo + "; foobar = "foo + bar"; }
+  makeExtensible = rattrs:
+    makeExtensibleAttrset (self: super: rattrs self) // {
+      __unfix__ = rattrs;
+      extend = f: makeExtensible (extends f rattrs);
+    };
+}
