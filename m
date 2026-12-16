From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/34] tiny-wii-backup-manager: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:16 +0000
Message-ID: <603347.patch.2d476fceee43@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/2d476fceee43a945fb10d1fc485e59c1abe9afff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index ab71aaa38e99..9414704c849a 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -12,7 +12,7 @@
   nix-update-script,
   openssl,
   pkg-config,
-  rustPackages_1_100,
+  rustPlatform,
   vulkan-loader,
   wayland,
   xdg-utils,
@@ -22,8 +22,7 @@
   zstd,
 }:
 
-# Cargo.toml has rust-version = "1.100"
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tiny-wii-backup-manager";
   version = "6.3.0";
 
