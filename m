From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] tiny-wii-backup-manager: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:59 +0000
Message-ID: <605228.patch.2eb8562019dd@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/2eb8562019dd4980f8a67a80cbbb3ab1ef8b26cb
X-GitHub-Login: whispersofthedawn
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
 
