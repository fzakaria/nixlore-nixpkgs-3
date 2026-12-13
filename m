From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] bcachefs-tools: directly override PKGCONFIG_GENERATORDIR
Date: Sun, 13 Dec 2026 15:54:51 +0000
Message-ID: <601905.patch.0b639e72c92d@nixpkgs.nixlore.dev>
In-Reply-To: <601905@nixpkgs.nixlore.dev>
References: <601905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601905/commits/0b639e72c92d6dd1fc8a4be287b50699ac5600d6
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a next commit, we're going to remove udev from the dependencies.
udev.dev contains share/systemd.pc so removing it will make the
"pkg-config --variable=systemdsystemgeneratordir systemd" command in the
Makefile fail. This is true even when the override environment variable
is set.

Setting PKGCONFIG_GENERATORDIR makes the Makefile skip the pkg-config
command.

This also makes the code more consistent.
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index e24ca2da05cb..67b8ab965f84 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -112,7 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     "INITRAMFS_DIR=${placeholder "out"}/etc/initramfs-tools"
     "DKMSDIR=${placeholder "dkms"}"
 
-    # Tries to install to the 'systemd-minimal' and 'udev' nix installation paths
+    # While adding systemdMinimal and udev to buildInputs would let the Makefile
+    # set these automatically using the paths in systemd.pc and udev.pc, they
+    # would point to systemdMinimal and udev's /lib instead of ours.
+    "PKGCONFIG_GENERATORDIR=$(out)/lib/systemd/system-generators"
     "PKGCONFIG_SERVICEDIR=$(out)/lib/systemd/system"
     "PKGCONFIG_UDEVDIR=$(out)/lib/udev"
   ]
@@ -128,7 +131,6 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
     "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
-    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMGENERATORDIR = "${placeholder "out"}/lib/systemd/system-generators";
   };
 
   doInstallCheck = true;
