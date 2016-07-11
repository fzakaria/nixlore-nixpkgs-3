From: "Jookia" <166291@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] kernel: Add 'novena' variant.
Date: Mon, 11 Jul 2016 06:12:11 +0000
Message-ID: <16857.patch.e66ee7108382@nixpkgs.nixlore.dev>
In-Reply-To: <16857@nixpkgs.nixlore.dev>
References: <16857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16857/commits/e66ee7108382dce15cbffaa1578cdf2f13486b98
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel is currently fetched from Xobs' GitHub repository, which I'm under
the assumption is being upstreamed.

This sets the platform's defconfig to be specific to the Novena, which
unfortunately breaks builds not using this kernel.
---
 pkgs/os-specific/linux/kernel/linux-novena.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                |  3 +++
 pkgs/top-level/platforms.nix                   |  5 ++---
 3 files changed, 19 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/os-specific/linux/kernel/linux-novena.nix

diff --git a/pkgs/os-specific/linux/kernel/linux-novena.nix b/pkgs/os-specific/linux/kernel/linux-novena.nix
new file mode 100644
index 000000000000..6cb576c1b1fe
--- /dev/null
+++ b/pkgs/os-specific/linux/kernel/linux-novena.nix
@@ -0,0 +1,14 @@
+{ stdenv, fetchurl, perl, buildLinux, ... } @ args:
+
+import ./generic.nix (args // rec {
+  version = "4.4-novena-r9";
+  modDirVersion = "4.4.0";
+
+  src = fetchurl {
+    url = "https://github.com/xobs/novena-linux/archive/v${version}.tar.gz";
+    name = "novena-linux-v${version}.tar.gz";
+    sha256 = "1wcv1y2yxgbcda16v1a2i1dypc1mppslcfdq2if8x0bicn6cb61m";
+  };
+
+  extraMeta.hydraPlatforms = [];
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9877d405d4c9..4c3e8156eb78 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11134,6 +11134,8 @@ in
     kernelPatches = [ kernelPatches.bridge_stp_helper ];
   };
 
+  linux_novena = callPackage ../os-specific/linux/kernel/linux-novena.nix { };
+
   linux_3_10 = callPackage ../os-specific/linux/kernel/linux-3.10.nix {
     kernelPatches = with kernelPatches; [ bridge_stp_helper link_lguest link_apm ]
       ++ lib.optionals ((platform.kernelArch or null) == "mips")
@@ -11381,6 +11383,7 @@ in
   # Build the kernel modules for the some of the kernels.
   linuxPackages_mptcp = self.linuxPackagesFor self.linux_mptcp linuxPackages_mptcp;
   linuxPackages_rpi = self.linuxPackagesFor self.linux_rpi linuxPackages_rpi;
+  linuxPackages_novena = linuxPackagesFor pkgs.linux_novena linuxPackages_novena;
   linuxPackages_3_10 = recurseIntoAttrs (self.linuxPackagesFor self.linux_3_10 linuxPackages_3_10);
   linuxPackages_3_10_tuxonice = self.linuxPackagesFor self.linux_3_10_tuxonice linuxPackages_3_10_tuxonice;
   linuxPackages_3_12 = recurseIntoAttrs (self.linuxPackagesFor self.linux_3_12 linuxPackages_3_12);
diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
index cc4d8b547ad1..1741029ba5b5 100644
--- a/pkgs/top-level/platforms.nix
+++ b/pkgs/top-level/platforms.nix
@@ -396,9 +396,8 @@ rec {
 
   novena = armv7l-hf-multiplatform // {
     name = "novena";
-    #kernelHeadersBaseConfig = "imx_v6_v7_defconfig";
-    kernelBaseConfig = "imx_v6_v7_defconfig"; # "novena_defconfig";
-    kernelArch = "arm";
+    kernelHeadersBaseConfig = "imx_v6_v7_defconfig";
+    kernelBaseConfig = "novena_defconfig"; # Requires Novena kernel.
     #uboot = "novena";
     # Only for uboot = uboot :
     #ubootConfig = "novena_config";
