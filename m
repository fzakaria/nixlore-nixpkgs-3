From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/34] aurelia: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:11 +0000
Message-ID: <603347.patch.1543975a95d4@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/1543975a95d4092aeb71f784539ac85aeddbec15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/aurelia/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index baf2529ace43..d41db60de1fa 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   aws-lc,
   cacert,
@@ -13,7 +13,7 @@
   xz,
 }:
 
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
   version = "0.6.2";
 
