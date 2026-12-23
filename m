From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rscue: unpin rustPackages_1_100
Date: Wed, 23 Dec 2026 22:49:48 +0000
Message-ID: <606683.patch.f5efbd2a2892@nixpkgs.nixlore.dev>
In-Reply-To: <606683@nixpkgs.nixlore.dev>
References: <606683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606683/commits/f5efbd2a28924833e917349bd1eddee061644081
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rscue/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rscue/package.nix b/pkgs/by-name/rs/rscue/package.nix
index 572ca2cd13e9..a8bf8cf4d5fa 100644
--- a/pkgs/by-name/rs/rscue/package.nix
+++ b/pkgs/by-name/rs/rscue/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   pkg-config,
   aws-lc,
@@ -9,7 +9,7 @@
   nix-update-script,
 }:
 
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rscue";
   version = "0.18.0";
   __structuredAttrs = true;
