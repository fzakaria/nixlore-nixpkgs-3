From: "klea" <klea@iwnp.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zram-generator: Remove systemd bound in pkgs
Date: Tue, 15 Dec 2026 12:04:40 +0000
Message-ID: <602744.patch.0705d09a448d@nixpkgs.nixlore.dev>
In-Reply-To: <602744@nixpkgs.nixlore.dev>
References: <602744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602744/commits/0705d09a448d3957ef612f6b7866993d0071a190
X-GitHub-Login: notklea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replacing systemd with systemdLibs, since it seems it wants it via
meson, even though it's not required to compile.
---
 pkgs/by-name/zr/zram-generator/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zr/zram-generator/package.nix b/pkgs/by-name/zr/zram-generator/package.nix
index 9952bcf85764..5d7863514c3a 100644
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
@@ -43,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    systemd
+    systemdLibs
   ];
 
   preBuild = ''
