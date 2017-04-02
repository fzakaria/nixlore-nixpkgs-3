From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] Remove OSX support
Date: Sun, 02 Apr 2017 22:23:23 +0000
Message-ID: <24578.patch.7bd45a5f5e29@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/7bd45a5f5e292595dcbb7c791280b5872a561286
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm done with osx. I'll stick to linux
---
 .../compilers/arm-frc-linux-gnueabi-gcc/default.nix |  1 +
 .../arm-frc-linux-gnueabi-eglibc/default.nix        | 13 ++++---------
 .../default.nix                                     | 10 ++++------
 .../misc/arm-frc-linux-gnueabi-binutils/default.nix |  1 +
 4 files changed, 10 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
index fa5370122671..72164ef02a14 100755
--- a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -86,6 +86,7 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
 
     priority = 4;
   };
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index 92398fce7c4b..8adbef8f5764 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, binutils, arm-frc-linux-gnueabi-linux-api-headers}:
+{stdenv, fetchurl, arm-frc-linux-gnueabi-linux-api-headers}:
 
 let
   _target = "arm-frc-linux-gnueabi";
@@ -35,15 +35,9 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  buildInputs = [ binutils ];
-
-  unpackPhase = ''
-    echo "starting unpack phase..."
-    for file in $srcs
-    do
-      ${binutils}/bin/ar x $file
+  unpackCmd = ''
+      ar x $curSrc
       tar xf data.tar.gz
-    done
   '';
 
   installPhase = ''
@@ -64,6 +58,7 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
 
     priority = 2;
   };
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index f06da677303c..fdf633396e84 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -1,4 +1,4 @@
-{stdenv, fetchurl, binutils}:
+{stdenv, fetchurl}:
 
 let
   _target = "arm-frc-linux-gnueabi";
@@ -17,11 +17,8 @@ stdenv.mkDerivation rec {
 
   phases = [ "unpackPhase" "installPhase" ];
 
-  buildInputs = [ binutils ];
-
-  unpackPhase = ''
-    echo "starting unpack phase..."
-    ${binutils}/bin/ar x $src
+  unpackCmd = ''
+    ar x $curSrc
     tar xf data.tar.gz
   '';
 
@@ -39,6 +36,7 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
 
     priority = 1;
   };
diff --git a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
index 7591717cb339..e563512c4da9 100755
--- a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
+++ b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
@@ -47,6 +47,7 @@ stdenv.mkDerivation rec {
     '';
     license = stdenv.lib.licenses.gpl2;
     maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
 
     priority = 3;
   };
