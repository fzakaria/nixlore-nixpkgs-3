From: "Cole Scott" <colescottsf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/17] Add meta attributes to packages
Date: Sun, 02 Apr 2017 22:23:14 +0000
Message-ID: <24578.patch.ca88ff474f99@nixpkgs.nixlore.dev>
In-Reply-To: <24578@nixpkgs.nixlore.dev>
References: <24578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24578/commits/ca88ff474f9919766ec280b8ef238a3f3d471f4a
X-GitHub-Login: colescott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../arm-frc-linux-gnueabi-gcc/default.nix     | 20 +++++++++++++++----
 .../arm-frc-linux-gnueabi-eglibc/default.nix  | 15 ++++++++++++--
 .../default.nix                               | 19 ++++++++++++++----
 .../default.nix                               | 14 +++++++++++--
 4 files changed, 56 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
index 62671c7cfb31..45f07024d1ae 100755
--- a/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
+++ b/pkgs/development/compilers/arm-frc-linux-gnueabi-gcc/default.nix
@@ -7,15 +7,11 @@ stdenv.mkDerivation rec {
   version = "4.9.4";
   name = "${_target}-gcc-${version}";
 
-  meta.priority = 4;
-
   src = fetchurl {
     url = "ftp://gcc.gnu.org/pub/gcc/releases/gcc-${version}/gcc-${version}.tar.bz2";
     sha256 = "6c11d292cd01b294f9f84c9a59c230d80e9e4a47e5c6355f046bb36d4f358092";
   };
 
-  buildInputs = [arm-frc-linux-gnueabi-binutils arm-frc-linux-gnueabi-eglibc arm-frc-linux-gnueabi-linux-api-headers elfutils libmpc gmp mpfr zlib];
-
   patches =
   [
     ./minorSOname.patch
@@ -23,6 +19,8 @@ stdenv.mkDerivation rec {
     ./format-error-fix.patch
   ];
 
+  buildInputs = [arm-frc-linux-gnueabi-binutils arm-frc-linux-gnueabi-eglibc arm-frc-linux-gnueabi-linux-api-headers elfutils libmpc gmp mpfr zlib];
+
   configurePhase = ''
     mkdir -p $out
     cp -r ${arm-frc-linux-gnueabi-binutils}/* $out
@@ -77,4 +75,18 @@ stdenv.mkDerivation rec {
 
     chmod 555 $out
   '';
+
+  meta = {
+    description = "FRC cross compiler";
+    longDescription = ''
+      arm-frc-linux-gnueabi-gcc is a cross compiler for building
+      code for FIRST Robotics Competition. Used as a cross compiler
+      for the NI RoboRio.
+    '';
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
+
+    priority = 4;
+  };
 }
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
index da0e0937d424..8adbef8f5764 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-eglibc/default.nix
@@ -30,8 +30,6 @@ stdenv.mkDerivation rec {
   version = "2.21";
   name = "${_target}-eglibc-${version}";
 
-  meta.priority = 2;
-
   sourceRoot = ".";
   inherit srcs;
 
@@ -51,4 +49,17 @@ stdenv.mkDerivation rec {
 
     cp -r ${arm-frc-linux-gnueabi-linux-api-headers}/* $out
   '';
+
+  meta = {
+    description = "FRC standard C lib";
+    longDescription = ''
+      eglibc library for the NI RoboRio to be used in compiling frc user
+      programs.
+    '';
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
+
+    priority = 2;
+  };
 }
diff --git a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
index 3120b8daeec6..fdf633396e84 100755
--- a/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
+++ b/pkgs/development/libraries/arm-frc-linux-gnueabi-linux-api-headers/default.nix
@@ -12,16 +12,14 @@ stdenv.mkDerivation rec {
   version = "3.19";
   name = "${_target}-linux-api-headers-${version}";
 
-  meta.priority = 1;
-
   sourceRoot = ".";
   inherit src;
 
   phases = [ "unpackPhase" "installPhase" ];
 
   unpackCmd = ''
-      ar x $curSrc
-      tar xf data.tar.gz
+    ar x $curSrc
+    tar xf data.tar.gz
   '';
 
   installPhase = ''
@@ -29,4 +27,17 @@ stdenv.mkDerivation rec {
     find . \( -name .install -o -name ..install.cmd \) -delete
     cp -r usr $out/${_target}
   '';
+
+  meta = {
+    description = "FRC linux api headers";
+    longDescription = ''
+      All linux api headers required to compile the arm-frc-linux-gnuaebi-gcc
+      cross compiler and all user programs.
+    '';
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
+
+    priority = 1;
+  };
 }
diff --git a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
index 87ad7ae9e089..e563512c4da9 100755
--- a/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
+++ b/pkgs/development/tools/misc/arm-frc-linux-gnueabi-binutils/default.nix
@@ -6,8 +6,6 @@ stdenv.mkDerivation rec {
   version = "2.28";
   name = "${_target}-binutils-${version}";
 
-  meta.priority = 3;
-
   src = fetchurl {
     url = "ftp://ftp.gnu.org/gnu/binutils/binutils-${version}.tar.bz2";
     sha256 = "369737ce51587f92466041a97ab7d2358c6d9e1b6490b3940eb09fb0a9a6ac88";
@@ -41,4 +39,16 @@ stdenv.mkDerivation rec {
 
     cp -r ${arm-frc-linux-gnueabi-eglibc}/* $out
   '';
+
+  meta = {
+    description = "FRC binutils";
+    longDescription = ''
+      binutils used to build arm-frc-linux-gnueabi and user programs.
+    '';
+    license = stdenv.lib.licenses.gpl2;
+    maintainers = [ stdenv.lib.maintainers.colescott ];
+    platforms = stdenv.lib.platforms.linux;
+
+    priority = 3;
+  };
 }
