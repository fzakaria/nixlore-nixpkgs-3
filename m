From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/43] qrdecode: reimplement using mkDerivation
Date: Tue, 24 Nov 2015 14:07:10 +0000
Message-ID: <11248.patch.8aa63b34dafb@nixpkgs.nixlore.dev>
In-Reply-To: <11248@nixpkgs.nixlore.dev>
References: <11248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11248/commits/8aa63b34dafb4de1ee60ab345a809814344f7fb0
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also mark as broken; I have verified that the build fails with
the original build recipe.
---
 pkgs/tools/graphics/qrdecode/default.nix | 41 ++++++++----------------
 pkgs/top-level/all-packages.nix          |  2 +-
 2 files changed, 14 insertions(+), 29 deletions(-)

diff --git a/pkgs/tools/graphics/qrdecode/default.nix b/pkgs/tools/graphics/qrdecode/default.nix
index f84780ab3c39..308183d7ae11 100644
--- a/pkgs/tools/graphics/qrdecode/default.nix
+++ b/pkgs/tools/graphics/qrdecode/default.nix
@@ -1,44 +1,29 @@
-args :  
-let 
-  lib = args.lib;
-  fetchurl = args.fetchurl;
-  fullDepEntry = args.fullDepEntry;
+{ stdenv, fetchurl, libpng, opencv }:
+
+stdenv.mkDerivation rec {
+  name = "libdecodeqr-${version}";
+  version = "0.9.3";
 
-  version = lib.attrByPath ["version"] "0.9.3" args; 
-  buildInputs = with args; [
-    libpng opencv
-  ];
-in
-rec {
   src = fetchurl {
     url = "mirror://debian/pool/main/libd/libdecodeqr/libdecodeqr_${version}.orig.tar.gz";
     sha256 = "1kmljwx69h7zq6zlp2j19bbpz11px45z1abw03acrxjyzz5f1f13";
   };
 
-  inherit buildInputs;
-  configureFlags = [];
-
-  /* doConfigure should be specified separately */
-  phaseNames = ["preConfigure" "doConfigure" "doMake" 
-  "createDirs"  "doMakeInstall" "postInstall"];
+  buildInputs = [ libpng opencv ];
 
-  preConfigure = fullDepEntry ''
+  preConfigure = ''
     cd src
     sed -e /LDCONFIG/d -i libdecodeqr/Makefile.in
     sed -e '/#include <cv.h>/a#include <ml.h>' -i libdecodeqr/imagereader.h
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${args.opencv}/include/opencv"
+    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I${opencv}/include/opencv"
     export NIX_LDFLAGS="$NIX_LDFLAGS -lcxcore"
-  '' ["doUnpack"];
-  postInstall = fullDepEntry ''
-    cp sample/simple/simpletest $out/bin/qrdecode 
-    cd ..
-  '' ["doMake"];
-  createDirs = fullDepEntry ''
-    mkdir -p $out/bin $out/lib $out/include $out/share
-  '' ["defEnsureDir"];
+  '';
+
+  preInstall = "mkdir -p $out/bin $out/lib $out/include $out/share";
+  postInstall = "cp sample/simple/simpletest $out/bin/qrdecode";
 
-  name = "libdecodeqr-" + version;
   meta = {
     description = "QR code decoder library";
+    broken = true;
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf920f7e64d7..139959427977 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11908,7 +11908,7 @@ let
     java = if stdenv.isLinux then jre else jdk;
   };
 
-  qrdecode = builderDefsPackage (callPackage ../tools/graphics/qrdecode) {
+  qrdecode = callPackage ../tools/graphics/qrdecode {
     libpng = libpng12;
     opencv = opencv_2_1;
   };
