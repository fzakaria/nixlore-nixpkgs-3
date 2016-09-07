From: "David Grayson" <davidegrayson@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] Fixed how a bunch of packages are built when crossSystem is present.
Date: Wed, 07 Sep 2016 06:24:22 +0000
Message-ID: <18386.patch.d53156cbaebf@nixpkgs.nixlore.dev>
In-Reply-To: <18386@nixpkgs.nixlore.dev>
References: <18386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18386/commits/d53156cbaebf916b1dfd90daa74f35dd07e8ff03
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gcc5:
- Make it so crossSystem and libcCross do not affect the native compiler.
- NOTE: We should do this for the other gcc versions too.

gccCrossStageStatic, gccCrossStageFinal:
- Use the real stdenv instead of using bootstrap tools.
  Bootstrap tools are a threat to the purity of the Nix system, so we
  should only use them to build the stdenv and nothing else.  Also,
  this seemed to fix a configure error I was getting with cross glibc
  for the Raspberry Pi.
- Explicitly disable langObjC and langObjCpp.

glibcCross:
- Use the real stdenv instead of using bootstrap tools.

libcCross1:
- Move the logic for picking this so it is closer to libcCrossChooser.

libiconv:
- Choose the nativeDrv and crossDrv independently so that the crossSystem
  does not affect the nativeDrv.

At this point, cross-compiling seems to work fine.  I tested it by
applying nix-build to this expression:

rec {
  myNixpkgsFunc = import ./nixpkgs;
  myNixpkgs = myNixpkgsFunc {};

  baseNixpkgsFunc = import ((import <nixpkgs> { }).fetchFromGitHub {
    owner = "NixOS";
    repo = "nixpkgs";
    rev = "d4eac0278ca188aa236b6a7f0fbb15f8ee4273d0";
    sha256 = "0mpx6bjvix7dfmgn6a2chmmicamz9v941fki0lgzfk2gw90fqg6w";
  });
  baseNixpkgs = baseNixpkgsFunc {};

  myTestsPass = (import ./nixpkgs/test/cross_system.nix).testsPass;

  gcc6Same = myNixpkgs.gcc6 == baseNixpkgs.gcc6;
  gcc5Same = myNixpkgs.gcc5 == baseNixpkgs.gcc5;
  gcc49Same = myNixpkgs.gcc49 == baseNixpkgs.gcc49;
  gcc48Same = myNixpkgs.gcc48 == baseNixpkgs.gcc48;
  gcc45Same = myNixpkgs.gcc45 == baseNixpkgs.gcc45;
  gccSame = gcc6Same && gcc5Same && gcc49Same && gcc45Same;

  testsPass = myTestsPass && gccSame;

  derivations = rec {
    recurseForDerivations = assert testsPass; true;

    rpiCrossSystem = {
      config = "armv6l-unknown-linux-gnueabi";
      bigEndian = false;
      arch = "arm";
      float = "hard";
      fpu = "vfp";
      withTLS = true;
      libc = "glibc";
      platform = myNixpkgs.platforms.raspberrypi;
      openssl.system = "linux-generic32";
      gcc = {
        arch = "armv6";
        fpu = "vfp";
        float = "softfp";
        abi = "aapcs-linux";
      };
    };
    rpiPkgs = myNixpkgsFunc { crossSystem = rpiCrossSystem; };
    rpiHello = rpiPkgs.hello.crossDrv;
  };
}
---
 pkgs/development/compilers/gcc/5/default.nix | 18 ++++---
 pkgs/top-level/all-packages.nix              | 54 +++++++++++++-------
 2 files changed, 48 insertions(+), 24 deletions(-)

diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
index 74f7f37e7f30..72fe6a7e01fc 100644
--- a/pkgs/development/compilers/gcc/5/default.nix
+++ b/pkgs/development/compilers/gcc/5/default.nix
@@ -232,7 +232,7 @@ stdenv.mkDerivation ({
 
   postPatch =
     if (stdenv.isGNU
-        || (libcCross != null                  # e.g., building `gcc.crossDrv'
+        || (cross != null && libcCross != null   # e.g., building `gcc.crossDrv'
             && libcCross ? crossConfig
             && libcCross.crossConfig == "i586-pc-gnu")
         || (crossGNU && libcCross != null))
@@ -241,7 +241,7 @@ stdenv.mkDerivation ({
       # in glibc, so add the right `-I' flags to the default spec string.
       assert libcCross != null -> libpthreadCross != null;
       let
-        libc = if libcCross != null then libcCross else stdenv.glibc;
+        libc = if cross != null && libcCross != null then libcCross else stdenv.glibc;
         gnu_h = "gcc/config/gnu.h";
         extraCPPDeps =
              libc.propagatedBuildInputs
@@ -271,7 +271,7 @@ stdenv.mkDerivation ({
       # On NixOS, use the right path to the dynamic linker instead of
       # `/lib/ld*.so'.
       let
-        libc = if libcCross != null then libcCross else stdenv.cc.libc;
+        libc = if cross != null && libcCross != null then libcCross else stdenv.cc.libc;
       in
         '' echo "fixing the \`GLIBC_DYNAMIC_LINKER' and \`UCLIBC_DYNAMIC_LINKER' macros..."
            for header in "gcc/config/"*-gnu.h "gcc/config/"*"/"*.h
@@ -284,8 +284,7 @@ stdenv.mkDerivation ({
         ''
     else null;
 
-  inherit noSysDirs staticCompiler langJava crossStageStatic
-    libcCross crossMingw;
+  inherit noSysDirs staticCompiler langJava;
 
   nativeBuildInputs = [ texinfo which gettext ]
     ++ (optional (perl != null) perl)
@@ -393,6 +392,7 @@ stdenv.mkDerivation ({
     xwithFpu = if xgccFpu != null then " --with-fpu=${xgccFpu}" else "";
     xwithFloat = if xgccFloat != null then " --with-float=${xgccFloat}" else "";
   in {
+    inherit crossStageStatic libcCross crossMingw;
     AR = "${stdenv.cross.config}-ar";
     LD = "${stdenv.cross.config}-ld";
     CC = "${stdenv.cross.config}-gcc";
@@ -469,7 +469,7 @@ stdenv.mkDerivation ({
 
                                    # On GNU/Hurd glibc refers to Mach & Hurd
                                    # headers.
-                                   ++ optionals (libcCross != null && libcCross ? "propagatedBuildInputs" )
+                                   ++ optionals (cross != null && libcCross != null && libcCross ? "propagatedBuildInputs" )
                                         libcCross.propagatedBuildInputs)));
 
   LIBRARY_PATH = concatStrings
@@ -547,4 +547,10 @@ stdenv.mkDerivation ({
 // optionalAttrs (!stripped || cross != null) { dontStrip = true; NIX_STRIP_DEBUG = 0; }
 
 // optionalAttrs (enableMultilib) { dontMoveLib64 = true; }
+
+# This is only here because it was here in previous commits and we
+# want to avoid a meaningless mass rebuild.  These variables get
+# overridden via crossAttrs in an actual cross-build.
+// { crossMingw = false; crossStageStatic = true; }
+
 )
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2e6dc1f8b023..8ac6d2daaf91 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4480,18 +4480,19 @@ in
 
   gccApple = throw "gccApple is no longer supported";
 
-  gccCrossStageStatic = let
-    libcCross1 =
-      if stdenv.cross.libc == "msvcrt" then windows.mingw_w64_headers
-      else if stdenv.cross.libc == "libSystem" then darwin.xcode
-      else null;
-    in wrapGCCCross {
-      gcc = forceNativeDrv (gcc.cc.override {
+  gccCrossStageStatic =
+    wrapGCCCross {
+      gcc = forceNativeDrv (callPackage ../development/compilers/gcc/5 {
         cross = crossSystem;
         crossStageStatic = true;
-        langCC = false;
+        noSysDirs = true;
+        profiledCompiler = gcc.cc.profiledCompiler;
+        isl = isl_0_14;
         libcCross = libcCross1;
         enableShared = false;
+        langCC = false;
+        langObjC = false;
+        langObjCpp = false;
       });
       libc = libcCross1;
       binutils = binutilsCross;
@@ -4507,13 +4508,20 @@ in
   };
 
   gccCrossStageFinal = wrapGCCCross {
-    gcc = forceNativeDrv (gcc.cc.override {
+    gcc = forceNativeDrv (callPackage ../development/compilers/gcc/5 {
       cross = crossSystem;
       crossStageStatic = false;
+      noSysDirs = true;
+      profiledCompiler = gcc.cc.profiledCompiler;
+      isl = isl_0_14;
+      libcCross = libcCross;
 
       # XXX: We have troubles cross-compiling libstdc++ on MinGW (see
       # <http://hydra.nixos.org/build/4268232>), so don't even try.
       langCC = crossSystem.config != "i686-pc-mingw32";
+
+      langObjC = false;
+      langObjCpp = false;
     });
     libc = libcCross;
     binutils = binutilsCross;
@@ -7432,13 +7440,20 @@ in
     withGd = true;
   };
 
-  glibcCross = forceNativeDrv (glibc.override {
+  glibcCross = forceNativeDrv (callPackage ../development/libraries/glibc {
+    installLocales = false;
     gccCross = gccCrossStageStatic;
     linuxHeaders = linuxHeadersCross;
   });
 
+  libcCross1 =
+    if crossSystem.libc == "msvcrt" then windows.mingw_w64_headers
+    else if crossSystem.libc == "libSystem" then darwin.xcode
+    else null;
+
   # We can choose:
-  libcCrossChooser = name: if name == "glibc" then glibcCross
+  libcCrossChooser = name:
+    if name == "glibc" then glibcCross
     else if name == "uclibc" then uclibcCross
     else if name == "msvcrt" then windows.mingw_w64
     else if name == "libSystem" then darwin.xcode
@@ -8306,13 +8321,16 @@ in
   # glibc provides libiconv so systems with glibc don't need to build libiconv
   # separately, but we also provide libiconvReal, which will always be a
   # standalone libiconv, just in case you want it
-  libiconv = if crossSystem != null then
-    (if crossSystem.libc == "glibc" then libcCross
-      else if crossSystem.libc == "libSystem" then darwin.libiconv
-      else libiconvReal)
-    else if stdenv.isGlibc then stdenv.cc.libc
-    else if stdenv.isDarwin then darwin.libiconv
-    else libiconvReal;
+  libiconv =
+    let
+      nativeDrv = if stdenv.isGlibc then stdenv.cc.libc
+        else if stdenv.isDarwin then darwin.libiconv
+        else libiconvReal;
+      crossDrv =
+        if crossSystem.libc == "glibc" then libcCross
+        else if crossSystem.libc == "libSystem" then darwin.libiconv
+        else libiconvReal.crossDrv;
+    in nativeDrv // { inherit crossDrv nativeDrv; };
 
   libiconvReal = callPackage ../development/libraries/libiconv {
     fetchurl = fetchurlBoot;
