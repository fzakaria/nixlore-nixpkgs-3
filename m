From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] u-boot: 2017.11 -> v2018.03-rc3
Date: Mon, 05 Mar 2018 13:00:08 +0000
Message-ID: <36340.patch.bad4d4c7dd9b@nixpkgs.nixlore.dev>
In-Reply-To: <36340@nixpkgs.nixlore.dev>
References: <36340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36340/commits/bad4d4c7dd9b3619b2e21fb854534afd48ae97e2
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this includes qemu-aarch64 support
---
 pkgs/misc/uboot/default.nix     | 24 ++++++++++++++++--------
 pkgs/top-level/all-packages.nix |  5 ++++-
 2 files changed, 20 insertions(+), 9 deletions(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 1bfcea1057e9..de4e5de06fa4 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchurl, fetchpatch, bc, dtc, openssl, python2
+{ stdenv, fetchFromGitHub, fetchpatch, bc, dtc, openssl, python2
 , hostPlatform
 }:
 
@@ -13,11 +13,13 @@ let
            stdenv.mkDerivation (rec {
 
     name = "uboot-${defconfig}-${version}";
-    version = "2017.11";
+    version = "v2018.03-rc3";
 
-    src = fetchurl {
-      url = "ftp://ftp.denx.de/pub/u-boot/u-boot-${version}.tar.bz2";
-      sha256 = "01bcsah5imy6m3fbjwhqywxg0pfk5fl8ks9ylb7kv3zmrb9qy0ba";
+    src = fetchFromGitHub {
+      owner = "u-boot";
+      repo = "u-boot";
+      rev = version;
+      sha256 = "056md2nx31p4mfnw01cps3kwpla3nm5q4khjfi3c98mf10csj8lc";
     };
 
     patches = [
@@ -34,8 +36,8 @@ let
         sha256 = "0bbw0q027xvzvdxxvpzjajg4rm30a8mb7z74b6ma9q0l7y7bi0c4";
       })
       (fetchpatch {
-        url = https://github.com/dezgeg/u-boot/commit/pythonpath-2017-11.patch;
-        sha256 = "162b2lglp307pzxsf9m7nnmzwxqd7xkwp5j85bm6bg1a38ngpl9v";
+        url = https://github.com/bendlas/u-boot/compare/f0f6917188ad660cf002c10095f46ecf748b8f58...d35c38015ea73db01466586ba7746f4a1fbf3890.patch;
+        sha256 = "1q0mxk1az11kqggylammdz4f2rwhv2vwcwx8ql19k1w9ys5w9x0a";
       })
     ];
 
@@ -150,12 +152,18 @@ in rec {
     filesToInstall = ["u-boot-sunxi-with-spl.bin"];
   };
 
-  ubootQemuArm = buildUBoot rec {
+  ubootQemuArm_32bit = buildUBoot rec {
     defconfig = "qemu_arm_defconfig";
     targetPlatforms = ["armv7l-linux"];
     filesToInstall = ["u-boot.bin"];
   };
 
+  ubootQemuArm_64bit = buildUBoot rec {
+    defconfig = "qemu_arm64_defconfig";
+    targetPlatforms = ["aarch64-linux"];
+    filesToInstall = ["u-boot.bin"];
+  };
+
   ubootRaspberryPi = buildUBoot rec {
     defconfig = "rpi_defconfig";
     targetPlatforms = ["armv6l-linux"];
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5f95a6ecaa61..79c05a784dbc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13787,7 +13787,8 @@ with pkgs;
     ubootOdroidXU3
     ubootOrangePiPc
     ubootPcduino3Nano
-    ubootQemuArm
+    ubootQemuArm_32bit
+    ubootQemuArm_64bit
     ubootRaspberryPi
     ubootRaspberryPi2
     ubootRaspberryPi3_32bit
@@ -13796,6 +13797,8 @@ with pkgs;
     ubootWandboard
     ;
 
+  ubootQemuArm = ubootQemuArm_32bit;
+
   # Non-upstream U-Boots:
   ubootSheevaplug = callPackage ../misc/uboot/sheevaplug.nix { };
 
