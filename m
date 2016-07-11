From: "Jookia" <166291@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] U-Boot: Add Novena target.
Date: Mon, 11 Jul 2016 06:12:12 +0000
Message-ID: <16857.patch.7b9ede90a42a@nixpkgs.nixlore.dev>
In-Reply-To: <16857@nixpkgs.nixlore.dev>
References: <16857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16857/commits/7b9ede90a42aeeb9990cb7998ac4d424d19995fd
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pulls from Xobs' upstream and installs binaries around the system.
---
 pkgs/misc/uboot/novena.nix      | 46 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 pkgs/top-level/platforms.nix    |  3 +--
 3 files changed, 49 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/misc/uboot/novena.nix

diff --git a/pkgs/misc/uboot/novena.nix b/pkgs/misc/uboot/novena.nix
new file mode 100644
index 000000000000..09735c10b8d8
--- /dev/null
+++ b/pkgs/misc/uboot/novena.nix
@@ -0,0 +1,46 @@
+{stdenv, fetchurl, unzip}:
+
+# We should enable this check once we have the cross target system information
+# assert stdenv.system == "armv5tel-linux" || crossConfig == "armv5tel-linux";
+
+let
+  version = "v2014.10.r8-novena";
+in stdenv.mkDerivation {
+  name = "uboot-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/xobs/u-boot-novena/archive/${version}.tar.gz";
+    name = "u-boot-novena-${version}.tar.gz";
+    sha256 = "0icdplngdqdk08j0xxmz9zzgnx4h2wg3kiniwx1cpjvm7ynjxslq";
+  };
+
+  configurePhase = ''
+    make novena_config
+  '';
+
+  patchPhase = ''
+    cp include/linux/compiler-gcc{4,5}.h
+  '';
+
+  buildPhase = ''
+    unset src
+    if test -z "$crossConfig"; then
+        make clean all
+    else
+        make clean all ARCH=arm CROSS_COMPILE=$crossConfig-
+    fi
+  '';
+
+  nativeBuildInputs = [ unzip ];
+
+  dontStrip = true;
+
+  installPhase = ''
+    mkdir -p $out
+    cp u-boot.img $out/u-boot.img
+    cp SPL $out/u-boot.spl
+
+    mkdir -p $out/bin
+    cp tools/{mkenvimage,dumpimage,mkimage} $out/bin
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4c3e8156eb78..ddea7c2c34dd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11792,6 +11792,8 @@ in
 
   ubootGuruplug = callPackage ../misc/uboot/guruplug.nix { };
 
+  ubootNovena = callPackage ../misc/uboot/novena.nix { };
+
   uclibc = callPackage ../os-specific/linux/uclibc { };
 
   uclibcCross = lowPrio (callPackage ../os-specific/linux/uclibc {
diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
index 1741029ba5b5..78e1a6cc5cc7 100644
--- a/pkgs/top-level/platforms.nix
+++ b/pkgs/top-level/platforms.nix
@@ -396,9 +396,8 @@ rec {
 
   novena = armv7l-hf-multiplatform // {
     name = "novena";
-    kernelHeadersBaseConfig = "imx_v6_v7_defconfig";
     kernelBaseConfig = "novena_defconfig"; # Requires Novena kernel.
-    #uboot = "novena";
+    uboot = "novena";
     # Only for uboot = uboot :
     #ubootConfig = "novena_config";
   };
