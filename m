From: "John Ericson" <Ericson2314@Yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP: Combined `applyGlobalOverrides` and `overridePackages`
Date: Wed, 18 Nov 2015 03:40:05 +0000
Message-ID: <11110.patch.fae1f0da9a30@nixpkgs.nixlore.dev>
In-Reply-To: <11110@nixpkgs.nixlore.dev>
References: <11110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11110/commits/fae1f0da9a3097bb104add4c1eea06a9f2f8ed19
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also support "chained" usage
---
 doc/functions.xml               | 29 ++++++++++---
 pkgs/top-level/all-packages.nix | 72 ++++++++++++++++-----------------
 2 files changed, 59 insertions(+), 42 deletions(-)

diff --git a/doc/functions.xml b/doc/functions.xml
index 39010f8ab145..e75dc5a96593 100644
--- a/doc/functions.xml
+++ b/doc/functions.xml
@@ -1,6 +1,6 @@
 <chapter xmlns="http://docbook.org/ns/docbook"
-	 xmlns:xlink="http://www.w3.org/1999/xlink"
-	 xml:id="chap-functions">
+         xmlns:xlink="http://www.w3.org/1999/xlink"
+         xml:id="chap-functions">
 
 <title>Functions reference</title>
 
@@ -30,6 +30,25 @@
 in ...</programlisting>
   </para>
 
+  <para>
+    It can be used multiple times in succession to "chain" overrides:
+
+    <programlisting>let
+  pkgs0 = import &lt;nixpkgs&gt; {};
+  pkgs1 = pkgs0.overridePackages (self: super: {
+    foo = null;
+  };
+  pkgs2 = pkgs1.overridePackages (self: super: {
+    foo = 1;
+    bar = super.foo;
+    baz = self.bar;
+  };
+  pkgs3 = pkgs2.overridePackages (self: super: {
+    bar = super.foo;
+  };
+in assert foo == 1; assert bar == 1; assert baz = 1; ...</programlisting>
+  </para>
+
   <para>
     The resulting <varname>newpkgs</varname> will have the new <varname>foo</varname>
     expression, and all other expressions depending on <varname>foo</varname> will also
@@ -37,7 +56,7 @@ in ...</programlisting>
   </para>
 
   <para>
-    The behavior of this function is similar to <link 
+    The behavior of this function is similar to <link
     linkend="sec-modify-via-packageOverrides">config.packageOverrides</link>.
   </para>
 
@@ -49,7 +68,7 @@ in ...</programlisting>
 
   <para>
     The <varname>super</varname> parameter refers to the old package set.
-    It's equivalent to <varname>pkgs</varname> in the above example.
+    It's equivalent to <varname>pkgs</varname> in the first example.
   </para>
 
 </section>
@@ -91,7 +110,7 @@ in ...</programlisting>
   <para>
     The function <varname>overrideDerivation</varname> is usually available for all the
     derivations in the nixpkgs expression (<varname>pkgs</varname>).
-  </para> 
+  </para>
   <para>
     It is used to create a new derivation by overriding the attributes of
     the original derivation according to the given function.
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f976ae0fb3b2..747508092586 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -98,32 +98,47 @@ let
   # (un-overriden) set of packages, allowing packageOverrides
   # attributes to refer to the original attributes (e.g. "foo =
   # ... pkgs.foo ...").
-  pkgs = applyGlobalOverrides (config.packageOverrides or (pkgs: {}));
-
-  # We don't want stdenv overrides in the case of cross-building, or
-  # otherwise the basic overrided packages will not be built with the
-  # crossStdenv adapter.
-  mkOverrides = pkgsVanilla: overrides: overrides // (lib.optionalAttrs
-    (pkgsVanilla.stdenv ? overrides && crossSystem == null)
-    (pkgsVanilla.stdenv.overrides pkgsVanilla));
-
-  # Return the complete set of packages, after applying the overrides
-  # returned by the `overrider' function (see above).  Warning: this
-  # function is very expensive!
-  applyGlobalOverrides = overrider:
+  pkgs = let
+      # Absolutely un-overriden packages, used to define stdenv before pkg overrides
+      pkgsVanilla = pkgsFun pkgsVanilla;
+    in overridePackages
+      pkgsVanilla
+      pkgsFun
+      # TODO: break compat and use self and super in config too.
+      (self: super: (config.packageOverrides or (pkgs: {})) super);
+
+
+  # Easily override this package set.
+  # Warning: this function is very expensive and must not be used
+  # from within the nixpkgs repository.
+  #
+  # See manual / XML for more documentation.
+  overridePackages = pkgsForStdenv: # pkgSet
+                     oldOverriders: # pkgSet -> pkgSet
+                     overrider:     # pkgSet -> pkgSet -> pkgSet
     let
-      # Call the overrider function.
-      overrides = mkOverrides pkgsVanilla (overrider pkgsOrig);
+      rawOverrides = overrider self super;
 
-      # Absolutely un-overriden packages, used to define stdenv before pkg overridesx
-      pkgsVanilla = pkgsFun pkgsVanilla;
+      # We don't want stdenv overrides in the case of cross-building, or
+      # otherwise the basic overrided packages will not be built with the
+      # crossStdenv adapter.
+      overrides = rawOverrides // (lib.optionalAttrs
+        (pkgsForStdenv.stdenv ? overrides && crossSystem == null)
+        (pkgsForStdenv.stdenv.overrides pkgsForStdenv));
 
       # The shallowly un-overriden packages, passed to `overrider'.
-      pkgsOrig = pkgsFun pkgs;
+      super = oldOverriders self;
+
+      # Allow downstream overriding
+      overrideMore = nextOverrider: overridePackages
+        self
+        (self: ((overrider self) (oldOverriders self)))
+        nextOverrider;
 
       # The overriden, final packages.
-      pkgs = pkgsOrig // overrides;
-    in pkgs;
+      self = super // overrides // { overridePackages = overrideMore; };
+    in self;
+
 
   # The package compositions.  Yes, this isn't properly indented.
   pkgsFun = pkgs: let
@@ -197,23 +212,6 @@ let
 
   newScope = extra: lib.callPackageWith (defaultScope // extra);
 
-  # Easily override this package set.
-  # Warning: this function is very expensive and must not be used
-  # from within the nixpkgs repository.
-  #
-  # Example:
-  #  pkgs.overridePackages (self: super: {
-  #    foo = super.foo.override { ... };
-  #  }
-  #
-  # The result is `pkgs' where all the derivations depending on `foo'
-  # will use the new version.
-  overridePackages = f:
-    let
-      newpkgs = pkgsFun newpkgs // overrides;
-      overrides = mkOverrides pkgs (f newpkgs pkgs);
-    in newpkgs;
-
   # Override system. This is useful to build i686 packages on x86_64-linux.
   forceSystem = system: kernel: (import ./all-packages.nix) {
     inherit system;
