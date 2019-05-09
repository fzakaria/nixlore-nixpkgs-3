From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/6]_treewide:_don=E2=80=99t_assume_we=E2=80=99re_all_am?= =?utf-8?q?ericans?=
Date: Thu, 09 May 2019 17:48:44 +0000
Message-ID: <61202.patch.e05d59a1bc89@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202/commits/e05d59a1bc89316eb3f0a15a8a25690d2fb31b20
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of places set LANG=“en_US.UTF-8” to get unicode working in
the Nix builder. This is very very bad! Not everyone who uses Nix
lives in the U.S. and is an English speaker. Instead we should use the
“C.UTF-8”, which is an UTF-8 capable version of the unlocalized C
locale. Please use this one!

The previous commit makes Glibc fall back to this locale when LANG is
unset. This is in line with the Musl behavior. As a result, the Nix
builder is made UTF-8 capable without any LOCALE_ARCHIVE or LANG hacks.
---
 pkgs/build-support/agda/default.nix                      | 6 ------
 pkgs/build-support/release/maven-build.nix               | 2 --
 pkgs/development/haskell-modules/generic-builder.nix     | 5 +----
 pkgs/development/haskell-modules/make-package-set.nix    | 4 ----
 pkgs/development/interpreters/elixir/generic-builder.nix | 3 ---
 5 files changed, 1 insertion(+), 19 deletions(-)

diff --git a/pkgs/build-support/agda/default.nix b/pkgs/build-support/agda/default.nix
index 16fe748c3e5c..209dfd678550 100644
--- a/pkgs/build-support/agda/default.nix
+++ b/pkgs/build-support/agda/default.nix
@@ -24,12 +24,6 @@ let
       self.buildDepends;
     buildDependsAgdaShareAgda = map (x: x + "/share/agda") self.buildDependsAgda;
 
-    # Not much choice here ;)
-    LANG = "en_US.UTF-8";
-    LOCALE_ARCHIVE = stdenv.lib.optionalString
-      stdenv.isLinux
-      "${glibcLocales}/lib/locale/locale-archive";
-
     everythingFile = "Everything.agda";
 
     propagatedBuildInputs = self.buildDependsAgda;
diff --git a/pkgs/build-support/release/maven-build.nix b/pkgs/build-support/release/maven-build.nix
index f7ea07baccbe..4999ce86683e 100644
--- a/pkgs/build-support/release/maven-build.nix
+++ b/pkgs/build-support/release/maven-build.nix
@@ -23,8 +23,6 @@ stdenv.mkDerivation ( rec {
     runHook preSetupPhase
 
     mkdir -p $out/nix-support
-    export LANG="en_US.UTF-8"
-    export LOCALE_ARCHIVE=$glibcLocales/lib/locale/locale-archive
     export M2_REPO=$TMPDIR/repository
 
     runHook postSetupPhase
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 87d3b5ae496c..6a750175cb43 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -6,7 +6,7 @@ let
   isCross = stdenv.buildPlatform != stdenv.hostPlatform;
   inherit (buildPackages)
     fetchurl removeReferencesTo
-    pkgconfig coreutils gnugrep gnused glibcLocales;
+    pkgconfig coreutils gnugrep gnused;
 in
 
 { pname
@@ -262,8 +262,6 @@ stdenv.mkDerivation ({
   buildInputs = otherBuildInputs ++ optionals (!isLibrary) propagatedBuildInputs;
   propagatedBuildInputs = optionals isLibrary propagatedBuildInputs;
 
-  LANG = "en_US.UTF-8";         # GHC needs the locale configured during the Haddock phase.
-
   prePatch = optionalString (editedCabalFile != null) ''
     echo "Replace Cabal file with edited version from ${newCabalFileUrl}."
     cp ${newCabalFile} ${pname}.cabal
@@ -513,6 +511,5 @@ stdenv.mkDerivation ({
 // optionalAttrs (postFixup != "")      { inherit postFixup; }
 // optionalAttrs (dontStrip)            { inherit dontStrip; }
 // optionalAttrs (hardeningDisable != []) { inherit hardeningDisable; }
-// optionalAttrs (stdenv.buildPlatform.libc == "glibc"){ LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive"; }
 )
 )
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index a4c040673487..8fb12caf2f86 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -128,8 +128,6 @@ let
       preferLocalBuild = true;
       allowSubstitutes = false;
       phases = ["installPhase"];
-      LANG = "en_US.UTF-8";
-      LOCALE_ARCHIVE = pkgs.lib.optionalString (buildPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";
       installPhase = ''
         export HOME="$TMP"
         mkdir -p "$out"
@@ -311,8 +309,6 @@ in package-set { inherit pkgs stdenv callPackage; } self // {
         nativeBuildInputs = [ ghcEnv ] ++ nativeBuildInputs ++ mkDrvArgs.nativeBuildInputs or [];
         phases = ["installPhase"];
         installPhase = "echo $nativeBuildInputs $buildInputs > $out";
-        LANG = "en_US.UTF-8";
-        LOCALE_ARCHIVE = pkgs.lib.optionalString (stdenv.hostPlatform.libc == "glibc") "${buildPackages.glibcLocales}/lib/locale/locale-archive";
         "NIX_${ghcCommandCaps}" = "${ghcEnv}/bin/${ghcCommand}";
         "NIX_${ghcCommandCaps}PKG" = "${ghcEnv}/bin/${ghcCommand}-pkg";
         # TODO: is this still valid?
diff --git a/pkgs/development/interpreters/elixir/generic-builder.nix b/pkgs/development/interpreters/elixir/generic-builder.nix
index b7e98af21097..5c1eae1ae2d4 100644
--- a/pkgs/development/interpreters/elixir/generic-builder.nix
+++ b/pkgs/development/interpreters/elixir/generic-builder.nix
@@ -22,9 +22,6 @@ in
 
     buildInputs = [ erlang rebar makeWrapper ];
 
-    LANG = "C.UTF-8";
-    LC_TYPE = "C.UTF-8";
-
     setupHook = ./setup-hook.sh;
 
     inherit debugInfo;
