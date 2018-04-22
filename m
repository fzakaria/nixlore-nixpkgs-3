From: "Langston Barrett" <langston.barrett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] agda: revamp builder, create agdaWithPackages, documentation
Date: Sun, 22 Apr 2018 00:24:23 +0000
Message-ID: <39318.patch.03ffd25178dc@nixpkgs.nixlore.dev>
In-Reply-To: <39318@nixpkgs.nixlore.dev>
References: <39318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39318/commits/03ffd25178dcbf53408120f458443e16bc943ea9
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build process for Agda packages now mirrors that of Idris packages.
There is an agdaWithPackages attribute that works like ghcWithPackages.
This should make it easier to implement building Agda binaries, since that
process can reuse agdaWithPackages.
---
 doc/languages-frameworks/agda.section.md  | 35 ++++++++++++
 doc/languages-frameworks/index.xml        |  1 +
 pkgs/build-support/agda/default.nix       | 67 +++++++++--------------
 pkgs/build-support/agda/with-packages.nix | 24 ++++++++
 pkgs/top-level/all-packages.nix           |  4 +-
 5 files changed, 89 insertions(+), 42 deletions(-)
 create mode 100644 doc/languages-frameworks/agda.section.md
 create mode 100644 pkgs/build-support/agda/with-packages.nix

diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
new file mode 100644
index 000000000000..8a787b44c3bd
--- /dev/null
+++ b/doc/languages-frameworks/agda.section.md
@@ -0,0 +1,35 @@
+---
+title: Agda in Nixpkgs
+author: Langston Barrett (@siddharthist)
+date: 2018-04-21
+---
+# Agda
+
+Everything is exposed to the user via the `agda` attribute.
+
+## Installing the compiler (with libraries)
+
+If you just want a shell with Agda available, run
+```
+nix run nixpkgs.haskellPackages.Agda
+```
+If you want to install Agda in your user profile, run
+```
+nix-env -iA nixos.haskellPackages.Agda 
+```
+
+<!-- TODO: does the following work with `nix run`? If so, how? -->
+
+If you need certain libraries, you can use the function `withPackages`:
+```
+nix-shell -p "agda.withPackages [AgdaStdlib]"
+```
+For instance, if you're working on adding a new Agda library `myNewPackage` to
+nixpkgs, you can test it out by running
+```
+nix-shell -I nixpkgs=$PWD -p "agda.withPackages [myNewPackage]"
+```
+
+## Building a binary with GHC
+
+This is not yet implemented.
diff --git a/doc/languages-frameworks/index.xml b/doc/languages-frameworks/index.xml
index a1c265f67484..9e4ac0da0f2e 100644
--- a/doc/languages-frameworks/index.xml
+++ b/doc/languages-frameworks/index.xml
@@ -13,6 +13,7 @@ in Nixpkgs to easily build packages for other programming languages,
 such as Perl or Haskell.  These are described in this chapter.</para>
 
 
+<xi:include href="agda.section.xml" />
 <xi:include href="beam.xml" />
 <xi:include href="bower.xml" />
 <xi:include href="coq.xml" />
diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 8a871cfeb51a..8be05544207c 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -1,28 +1,34 @@
-# Builder for Agda packages. Mostly inspired by the cabal builder.
+# Builder for Agda packages. Mostly inspired by the Idris builder.
 #
-# Contact: stdenv.lib.maintainers.fuuzetsu
+# Contacts: stdenv.lib.maintainers.fuuzetsu
+#           stdenv.lib.maintainers.siddharthist
 
-{ stdenv, Agda, glibcLocales
-, writeScriptBin
+{ stdenv, Agda, callPackage, glibcLocales, writeScriptBin
 , extension ? (self: super: {})
 }:
 
 with stdenv.lib.strings;
 
 let
+  withPackages = packages: callPackage ./with-packages.nix {
+    inherit Agda;
+    packages = packages;
+  };
   defaults = self : {
-    # There is no Hackage for Agda so we require src.
-    inherit (self) src name;
-
-    isAgdaPackage = true;
+    inherit (self) name;
 
-    buildInputs = [ Agda ] ++ self.buildDepends;
-    buildDepends = [];
+    isAgdaLibrary = true;
 
     buildDependsAgda = stdenv.lib.filter
-      (dep: dep ? isAgdaPackage && dep.isAgdaPackage)
+      (dep: dep ? isAgdaLibrary && dep.isAgdaLibrary)
       self.buildDepends;
-    buildDependsAgdaShareAgda = map (x: x + "/share/agda") self.buildDependsAgda;
+
+    # The version of Agda which will automatically include all our libraries
+    agda-with-packages = withPackages self.buildDependsAgda;
+
+    buildInputs = [ self.agda-with-packages ] ++ self.buildDepends;
+
+    buildDepends = [];
 
     # Not much choice here ;)
     LANG = "en_US.UTF-8";
@@ -45,48 +51,29 @@ let
     # would make a direct copy of the whole thing.
     topSourceDirectories = [ "src" ];
 
+    extraAgdaFlags = [ ];
+
     # FIXME: `dirOf self.everythingFile` is what we really want, not hardcoded "./"
-    includeDirs = self.buildDependsAgdaShareAgda
-                  ++ self.sourceDirectories ++ self.topSourceDirectories
-                  ++ [ "." ];
+    includeDirs = self.sourceDirectories ++ self.topSourceDirectories ++ [ "." ];
     buildFlags = concatStringsSep " " (map (x: "-i " + x) self.includeDirs);
 
-    agdaWithArgs = "${Agda}/bin/agda ${self.buildFlags}";
-
     buildPhase = ''
-      runHook preBuild
-      ${self.agdaWithArgs} ${self.everythingFile}
-      runHook postBuild
+      ${self.agda-with-packages}/bin/agda ${self.buildFlags} ${self.everythingFile}
     '';
 
     installPhase = let
       srcFiles = self.sourceDirectories
                  ++ map (x: x + "/*") self.topSourceDirectories;
     in ''
-      runHook preInstall
       mkdir -p $out/share/agda
       cp -pR ${concatStringsSep " " srcFiles} $out/share/agda
-      runHook postInstall
     '';
-
-    passthru = {
-      env = stdenv.mkDerivation {
-        name = "interactive-${self.name}";
-        inherit (self) LANG LOCALE_ARCHIVE;
-        AGDA_PACKAGE_PATH = concatMapStrings (x: x + ":") self.buildDependsAgdaShareAgda;
-        buildInputs = let
-          # Makes a wrapper available to the user. Very useful in
-          # nix-shell where all dependencies are -i'd.
-          agdaWrapper = writeScriptBin "agda" ''
-            ${self.agdaWithArgs} "$@"
-          '';
-        in [agdaWrapper] ++ self.buildDepends;
-      };
-    };
   };
 in
-{ mkDerivation = args: let
-      super = defaults self // args self;
-      self  = super // extension self super;
+{
+  inherit withPackages;
+  mkDerivation = args:
+    let super = defaults self // args self;
+        self  = super // extension self super;
     in stdenv.mkDerivation self;
 }
diff --git a/pkgs/build-support/agda/with-packages.nix b/pkgs/build-support/agda/with-packages.nix
new file mode 100644
index 000000000000..79d268e3acd7
--- /dev/null
+++ b/pkgs/build-support/agda/with-packages.nix
@@ -0,0 +1,24 @@
+# Build a version of Agda with a set of packages visible
+# packages: The packages visible to Agda
+# This file is inspired by idris-modules/with-packages.nix
+{ symlinkJoin, lib, Agda, makeWrapper, packages }:
+
+let paths' = lib.filter (dep: dep ? isAgdaLibrary && dep.isAgdaLibrary)
+                        (lib.closePropagation packages);
+    packagesShareAgda = map (x: x + "/share/agda") paths';
+    buildFlags = builtins.concatStringsSep " " (map (x: "-i " + x) packagesShareAgda);
+
+in symlinkJoin rec {
+
+  inherit (Agda) version meta;
+
+  name = Agda.name + "-with-packages";
+
+  paths = paths' ++ [ Agda ];
+
+  buildInputs = [ makeWrapper ] ++ paths;
+
+  postBuild = ''
+    wrapProgram $out/bin/agda --add-flags '${buildFlags}'
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e44665cd264c..1cb51e269f1a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11971,11 +11971,11 @@ with pkgs;
 
   ### DEVELOPMENT / LIBRARIES / AGDA
 
-  agda = callPackage ../build-support/agda {
+  agda = (callPackage ../build-support/agda {
     glibcLocales = if pkgs.stdenv.isLinux then pkgs.glibcLocales else null;
     extension = self : super : { };
     inherit (haskellPackages) Agda;
-  };
+  });
 
   agdaBase = callPackage ../development/libraries/agda/agda-base { };
 
