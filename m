From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] aurelia: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:54 +0000
Message-ID: <605228.patch.de107a6fbf92@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/de107a6fbf92cc1858811708287616b2ba8bc930
X-GitHub-Login: whispersofthedawn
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
 
