From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matrix-authentication-service: fix build with rust 1.98
Date: Fri, 18 Dec 2026 14:18:33 +0000
Message-ID: <604226.patch.808eb7446546@nixpkgs.nixlore.dev>
In-Reply-To: <604226@nixpkgs.nixlore.dev>
References: <604226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604226/commits/808eb7446546e46c52f955db364684a60fda44cc
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error[E0658]: use of unstable library feature `result_option_map_or_default`

Not-cherry-picked-because: Different default Rust version on master
---
 pkgs/by-name/ma/matrix-authentication-service/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/matrix-authentication-service/package.nix b/pkgs/by-name/ma/matrix-authentication-service/package.nix
index 01b33f34612e..0a5ac9c48511 100644
--- a/pkgs/by-name/ma/matrix-authentication-service/package.nix
+++ b/pkgs/by-name/ma/matrix-authentication-service/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  rustPackages_1_97,
+  rustPackages_1_98,
   fetchFromGitHub,
   fetchPnpmDeps,
   pnpm_11,
@@ -20,7 +20,7 @@
 let
   pnpm = pnpm_11;
 in
-rustPackages_1_97.rustPlatform.buildRustPackage (finalAttrs: {
+rustPackages_1_98.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "matrix-authentication-service";
   version = "1.31.0";
 
