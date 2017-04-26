From: "Yuri Aisaka" <yuri.aisaka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imagej: init at 150
Date: Wed, 26 Apr 2017 15:36:42 +0000
Message-ID: <25247.patch.901894f52ac9@nixpkgs.nixlore.dev>
In-Reply-To: <25247@nixpkgs.nixlore.dev>
References: <25247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25247/commits/901894f52ac98de35a575a063b6e2a5111ef5f4f
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imagej/default.nix | 40 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 34 +++++++++-------
 2 files changed, 60 insertions(+), 14 deletions(-)
 create mode 100644 pkgs/applications/graphics/imagej/default.nix

diff --git a/pkgs/applications/graphics/imagej/default.nix b/pkgs/applications/graphics/imagej/default.nix
new file mode 100644
index 000000000000..64163874c3d0
--- /dev/null
+++ b/pkgs/applications/graphics/imagej/default.nix
@@ -0,0 +1,40 @@
+{ stdenv, lib, fetchurl, jre, unzip, makeWrapper }:
+
+rec {
+  imagej = imagej150;
+
+  imagej150 = stdenv.mkDerivation rec {
+    name = "imagej-${version}";
+    version = "150";
+
+    src = fetchurl {
+      url = "http://wsr.imagej.net/distros/cross-platform/ij150.zip";
+      sha256 = "97aba6fc5eb908f5160243aebcdc4965726693cb1353d9c0d71b8f5dd832cb7b";
+    };
+    buildInputs = [ unzip makeWrapper ];
+    inherit jre;
+
+    # JAR files that are intended to be used by other packages
+    # should go to $out/share/java.
+    installPhase = ''
+      mkdir -p $out/share/java
+      cp ij.jar $out/share/java
+      mkdir $out/bin
+      makeWrapper ${jre}/bin/java $out/bin/imagej \
+        --add-flags "-cp $out/share/java/ij.jar ij.ImageJ"
+    '';
+  };
+
+  meta = {
+    homepage = https://imagej.nih.gov/ij/;
+    description = "Image processing and analysis in Java";
+    longDescription = ''
+      ImageJ is a public domain Java image processing program
+      inspired by NIH Image for the Macintosh.
+      It runs on any computer with a Java 1.4 or later virtual machine.
+    '';
+    license = lib.licenses.publicDomain;
+    platforms = with stdenv.lib.platforms; linux ++ darwin;
+    maintainers = [ "Yuri Aisaka <yuri.aisaka+nix@gmail.com>" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2f7d6ea92b57..ad88c7d1195c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4988,10 +4988,10 @@ with pkgs;
         libcCross = libcCross1;
         enableShared = false;
         # Why is this needed?
-        inherit (forcedNativePackages) binutils;
+        inherit (forcedNativePackages) binutilsCross;
       };
       libc = libcCross1;
-      inherit (forcedNativePackages) binutils;
+      binutils = binutilsCross;
       cross = targetPlatform;
   };
 
@@ -4999,7 +4999,7 @@ with pkgs;
   gccCrossMingw2 = assert targetPlatform != buildPlatform; wrapGCCCross {
     gcc = gccCrossStageStatic.gcc;
     libc = windows.mingw_headers2;
-    inherit (forcedNativePackages) binutils;
+    binutils = binutilsCross;
     cross = targetPlatform;
   };
 
@@ -5012,10 +5012,10 @@ with pkgs;
       # <http://hydra.nixos.org/build/4268232>), so don't even try.
       langCC = targetPlatform.config != "i686-pc-mingw32";
       # Why is this needed?
-      inherit (forcedNativePackages) binutils;
+      inherit (forcedNativePackages) binutilsCross;
     };
     libc = libcCross;
-    inherit (forcedNativePackages) binutils;
+    binutils = binutilsCross;
     cross = targetPlatform;
   };
 
@@ -6342,16 +6342,20 @@ with pkgs;
 
   binutils = if stdenv.isDarwin then darwin.binutils else binutils-raw;
 
-  binutils-raw = callPackage ../development/tools/misc/binutils {
-    # FHS sys dirs presumably only have stuff for the build platform
-    noSysDirs = (targetPlatform != buildPlatform) || noSysDirs;
-    cross = if targetPlatform != hostPlatform then targetPlatform else null;
-  };
+  binutils-raw = callPackage ../development/tools/misc/binutils { inherit noSysDirs; };
 
-  binutils_nogold = lowPrio (binutils-raw.override {
+  binutils_nogold = lowPrio (callPackage ../development/tools/misc/binutils {
+    inherit noSysDirs;
     gold = false;
   });
 
+  binutilsCross = assert targetPlatform != buildPlatform; lowPrio (
+    if targetPlatform.libc == "libSystem" then darwin.cctools_cross
+    else forcedNativePackages.binutils.override {
+      noSysDirs = true;
+      cross = targetPlatform;
+    });
+
   bison2 = callPackage ../development/tools/parsing/bison/2.x.nix { };
   bison3 = callPackage ../development/tools/parsing/bison/3.x.nix { };
   bison = bison3;
@@ -12308,7 +12312,7 @@ with pkgs;
 
     w32api = callPackage ../os-specific/windows/w32api {
       gccCross = gccCrossStageStatic;
-      binutils = binutils;
+      binutilsCross = binutilsCross;
     };
 
     w32api_headers = w32api.override {
@@ -12317,7 +12321,7 @@ with pkgs;
 
     mingw_runtime = callPackage ../os-specific/windows/mingwrt {
       gccCross = gccCrossMingw2;
-      binutils = binutils;
+      binutilsCross = binutilsCross;
     };
 
     mingw_runtime_headers = mingw_runtime.override {
@@ -12341,7 +12345,7 @@ with pkgs;
 
     mingw_w64 = callPackage ../os-specific/windows/mingw-w64 {
       gccCross = gccCrossStageStatic;
-      binutils = binutils;
+      binutilsCross = binutilsCross;
     };
 
     mingw_w64_headers = callPackage ../os-specific/windows/mingw-w64 {
@@ -14197,6 +14201,8 @@ with pkgs;
     inherit (perlPackages.override { pkgs = pkgs // { imagemagick = imagemagickBig;}; }) PerlMagick;
   };
 
+  imagej = callPackage ../applications/graphics/imagej { };
+
   imagemagick_light = imagemagick.override {
     bzip2 = null;
     zlib = null;
