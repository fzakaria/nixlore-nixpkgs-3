From: "beviu" <contact@beviu.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] bcachefs-tools: directly override PKGCONFIG_GENERATORDIR
Date: Thu, 24 Dec 2026 09:41:00 +0000
Message-ID: <606832.patch.8fd4a2cb23ca@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/8fd4a2cb23cacc6c50ffa862d69c73bf0774ae53
X-GitHub-Login: vcunat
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

(cherry picked from commit 40e758659ab4196f443dfb759ec24829d6852c7a)
---
 pkgs/by-name/bc/bcachefs-tools/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bc/bcachefs-tools/package.nix b/pkgs/by-name/bc/bcachefs-tools/package.nix
index 91d8b0956d73..85696c3c3006 100644
--- a/pkgs/by-name/bc/bcachefs-tools/package.nix
+++ b/pkgs/by-name/bc/bcachefs-tools/package.nix
@@ -102,7 +102,10 @@ stdenv.mkDerivation (finalAttrs: {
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
@@ -118,7 +121,6 @@ stdenv.mkDerivation (finalAttrs: {
   env = {
     CARGO_BUILD_TARGET = stdenv.hostPlatform.rust.rustcTargetSpec;
     "CARGO_TARGET_${stdenv.hostPlatform.rust.cargoEnvVarTarget}_LINKER" = "${stdenv.cc.targetPrefix}cc";
-    PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMGENERATORDIR = "${placeholder "out"}/lib/systemd/system-generators";
   };
 
   doInstallCheck = true;
