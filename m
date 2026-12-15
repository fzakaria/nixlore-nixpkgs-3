From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zram-generator: Late-bind systemd
Date: Tue, 15 Dec 2026 12:04:40 +0000
Message-ID: <602744.patch.01e855a5250a@nixpkgs.nixlore.dev>
In-Reply-To: <602744@nixpkgs.nixlore.dev>
References: <602744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602744/commits/01e855a5250a3df430612b7974a9112d3b9010be
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing systemd with systemdLibs, and have it use a late-boud systemd

meow: you won't see this.
---
 pkgs/by-name/zr/zram-generator/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 9952bcf85764..2d51cf30e7e2 100644
--- a/pkgs/by-name/zr/zram-generator/package.nix
+++ b/pkgs/by-name/zr/zram-generator/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   bash,
   ronn,
-  systemd,
+  systemdLibs,
   kmod,
   nixosTests,
 }:
@@ -31,7 +31,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     substituteInPlace Makefile \
       --replace-fail 'target/$(BUILDTYPE)' 'target/${stdenv.hostPlatform.rust.rustcTargetSpec}/$(BUILDTYPE)'
     substituteInPlace src/generator.rs \
-      --replace-fail 'Command::new("systemd-detect-virt")' 'Command::new("${systemd}/bin/systemd-detect-virt")' \
       --replace-fail 'Command::new("modprobe")' 'Command::new("${kmod}/bin/modprobe")'
     substituteInPlace src/config.rs \
       --replace-fail 'Command::new("/bin/sh")' 'Command::new("${bash}/bin/sh")'
@@ -43,13 +42,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   preBuild = ''
     # embedded into the binary at build time
     # https://github.com/systemd/zram-generator/blob/v1.2.0/Makefile#LL11-L11C56
-    export SYSTEMD_UTIL_DIR=$($PKG_CONFIG --variable=systemdutildir systemd)
+    export SYSTEMD_UTIL_DIR=/run/current-system/sw/lib/systemd
   '';
 
   # error[E0432]: unresolved import `self::consts`
