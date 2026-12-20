From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] tangled-cli: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:34:00 +0000
Message-ID: <605228.patch.08640759470f@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/08640759470f354b05cdcaca7ef256780c6a7508
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tangled-cli/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ta/tangled-cli/package.nix b/pkgs/by-name/ta/tangled-cli/package.nix
index 7cc2604abfef..eb13322ddd26 100644
--- a/pkgs/by-name/ta/tangled-cli/package.nix
+++ b/pkgs/by-name/ta/tangled-cli/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromTangled,
   pkg-config,
   aws-lc,
@@ -12,8 +12,7 @@
   writableTmpDirAsHomeHook,
 }:
 
-# tangled-sdk overflows the query depth limit with rustc 1.99
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tangled-cli";
   version = "0.1.0";
   __structuredAttrs = true;
