From: "Jookia" <166291@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] platforms: Add 'novena' platform.
Date: Mon, 11 Jul 2016 06:12:10 +0000
Message-ID: <16857.patch.42a6db7aa58d@nixpkgs.nixlore.dev>
In-Reply-To: <16857@nixpkgs.nixlore.dev>
References: <16857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16857/commits/42a6db7aa58de5e1345efca387abd0dc1babc249
X-GitHub-Login: Jookia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This platform is intended to target the Novena laptop, based on the ARM i.MX6
board. As such the platform uses configuration for that chipset until support
for the Novena kernel is added.

Following the lead of the Raspberry Pi 2, the platform is configured for binary
compatibility with the Beaglebone despite a possible performance hit.
---
 pkgs/top-level/platforms.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/top-level/platforms.nix b/pkgs/top-level/platforms.nix
index 3c94501b1a53..cc4d8b547ad1 100644
--- a/pkgs/top-level/platforms.nix
+++ b/pkgs/top-level/platforms.nix
@@ -394,6 +394,16 @@ rec {
     uboot = null;
   };
 
+  novena = armv7l-hf-multiplatform // {
+    name = "novena";
+    #kernelHeadersBaseConfig = "imx_v6_v7_defconfig";
+    kernelBaseConfig = "imx_v6_v7_defconfig"; # "novena_defconfig";
+    kernelArch = "arm";
+    #uboot = "novena";
+    # Only for uboot = uboot :
+    #ubootConfig = "novena_config";
+  };
+
   armv7l-hf-multiplatform = {
     name = "armv7l-hf-multiplatform";
     kernelMajor = "2.6"; # Using "2.6" enables 2.6 kernel syscalls in glibc.
