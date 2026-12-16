From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.nxp-pn5xx: install module through modules_install
Date: Wed, 16 Dec 2026 20:12:33 +0000
Message-ID: <603390.patch.132ee7313e5f@nixpkgs.nixlore.dev>
In-Reply-To: <603390@nixpkgs.nixlore.dev>
References: <603390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603390/commits/132ee7313e5fd264fc17f20cdf43858baf7d1ca0
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since aggregateModules merges the certificates of external modules,
building a system with hardware.nfc-nci.enable fails with

  cat: kernel/drivers/nfc/pn5xx_i2c.ko.cer: No such file or directory

because the driver's install target copies pn5xx_i2c.ko by hand.
Install through kbuild's modules_install instead, which signs the
module and writes pn5xx_i2c.ko.cer, like the fixes for the other
external modules.

Part of https://github.com/NixOS/nixpkgs/issues/575192
---
 pkgs/os-specific/linux/nxp-pn5xx/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nxp-pn5xx/default.nix b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
index db9eaf0111b8..195918ac2dec 100644
--- a/pkgs/os-specific/linux/nxp-pn5xx/default.nix
+++ b/pkgs/os-specific/linux/nxp-pn5xx/default.nix
@@ -23,9 +23,21 @@ stdenv.mkDerivation (finalAttrs: {
   makeFlags = kernelModuleMakeFlags ++ [
     "KERNELRELEASE=${kernel.modDirVersion}"
     "BUILD_KERNEL_PATH=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
-    "INSTALL_MOD_PATH=$(out)/lib/modules/${kernel.modDirVersion}"
+    "INSTALL_MOD_PATH=${placeholder "out"}"
+    "INSTALL_MOD_DIR=kernel/drivers/nfc"
   ];
 
+  # The driver's install target copies pn5xx_i2c.ko by hand, so call kbuild's
+  # modules_install instead; it signs the module and writes the
+  # pn5xx_i2c.ko.cer certificate aggregateModules expects.
+  installFlags = [
+    "-C"
+    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+    "M=$(PWD)"
+  ];
+
+  installTargets = [ "modules_install" ];
+
   doInstallCheck = true;
 
   postInstall = ''
