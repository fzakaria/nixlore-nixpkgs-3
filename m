From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: freeimage/imv
Date: Tue, 14 Jan 2020 02:20:58 +0000
Message-ID: <77655.patch.d08256ff2755@nixpkgs.nixlore.dev>
In-Reply-To: <77655@nixpkgs.nixlore.dev>
References: <77655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77655/commits/d08256ff27559381d00308f3be9c3090fa9e9ef6
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/imv/default.nix    |  2 +-
 .../libraries/freeimage/default.nix           | 27 +++++++++++++++++--
 2 files changed, 26 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/graphics/imv/default.nix b/pkgs/applications/graphics/imv/default.nix
index 26a6cabf7841..1d720a06c9cc 100644
--- a/pkgs/applications/graphics/imv/default.nix
+++ b/pkgs/applications/graphics/imv/default.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation rec {
     homepage    = https://github.com/eXeC64/imv;
     license     = licenses.gpl2;
     maintainers = with maintainers; [ rnhmjoj markus1189 ];
-    platforms   = [ "i686-linux" "x86_64-linux" ];
+    platforms   = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
   };
 }
diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
index 188543bf7bf7..bc0d809c0ab6 100644
--- a/pkgs/development/libraries/freeimage/default.nix
+++ b/pkgs/development/libraries/freeimage/default.nix
@@ -1,5 +1,17 @@
-{ lib, stdenv, fetchurl, unzip, darwin }:
+{ lib, stdenv, dos2unix, fetchurl, unzip, darwin, patchutils }:
 
+let
+  patchVersion = "1.6.37";
+
+  patch_apng = fetchurl {
+    url = "mirror://sourceforge/libpng-apng/libpng-${patchVersion}-apng.patch.gz";
+    sha256 = "1dh0250mw9b2hx7cdmnb2blk7ddl49n6vx8zz7jdmiwxy38v4fw2"; # patch.gz
+  };
+  arm_patch_src = fetchurl {
+    url = "mirror://sourceforge/apng/libpng-${patchVersion}-apng.patch.gz";
+    sha256 = "0g38frllvg6a2x2g0b6irgc2xvhbgi9bfpimkfkqgcz2c35y1n8h";
+  };
+in
 stdenv.mkDerivation {
   name = "freeimage-3.18.0";
 
@@ -10,7 +22,7 @@ stdenv.mkDerivation {
 
   patches = lib.optional stdenv.isDarwin ./dylib.patch;
 
-  buildInputs = [ unzip ] ++ lib.optional stdenv.isDarwin darwin.cctools;
+  buildInputs = [ unzip dos2unix ] ++ lib.optional stdenv.isDarwin darwin.cctools;
 
   prePatch = if stdenv.isDarwin then ''
     sed -e 's/$(shell xcrun -find clang)/clang/g' \
@@ -28,6 +40,16 @@ stdenv.mkDerivation {
         -e 's@-o root -g root@@' \
         -e 's@ldconfig@echo not running ldconfig@' \
         -i Makefile.gnu Makefile.fip
+  '' + ''
+    (
+      cd ./Source/LibPNG
+      find . -type f -print0 | xargs -0 dos2unix
+      gunzip < ${patch_apng} >patch
+      cat ${patch_arm} >patch3
+      ${patchutils}/bin/filterdiff -p1 --exclude '*scripts/*' > patch2
+      patch -Np1 <patch2
+      patch -Np1 <patch3
+    )
   '';
 
   postBuild = lib.optionalString (!stdenv.isDarwin) ''
@@ -52,3 +74,4 @@ stdenv.mkDerivation {
     platforms = with lib.platforms; unix;
   };
 }
+
