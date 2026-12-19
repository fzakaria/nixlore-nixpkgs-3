From: "Ignacio Serrano" <ignic@ignic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.it87: install module on updates dir
Date: Sat, 19 Dec 2026 13:49:00 +0000
Message-ID: <604661.patch.2f521cf687cf@nixpkgs.nixlore.dev>
In-Reply-To: <604661@nixpkgs.nixlore.dev>
References: <604661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604661/commits/2f521cf687cf954b4815928c06ce46153942f6f7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c580af99fe6a657863b5b8ca6b57e4967a7f7660)
---
 pkgs/os-specific/linux/it87/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index 93fefa9a4cd8..21d3585990b0 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -34,9 +34,8 @@ stdenv.mkDerivation rec {
   makeFlags = kernelModuleMakeFlags ++ [
     "TARGET=${kernel.modDirVersion}"
     "KERNEL_MODULES=${KDIR}"
-    "MODDESTDIR=$(out)/lib/modules/${kernel.modDirVersion}/kernel/drivers/hwmon"
     "INSTALL_MOD_PATH=${placeholder "out"}"
-    "INSTALL_MOD_DIR=kernel/drivers/hwmon"
+    "INSTALL_MOD_DIR=updates"
   ];
 
   installTargets = [ "modules_install" ];
