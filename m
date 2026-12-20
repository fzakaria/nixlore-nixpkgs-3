From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] sonora: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:57 +0000
Message-ID: <605228.patch.d18fede70430@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/d18fede70430fafebc8f994457d8fdfe8845a34c
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonora/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/sonora/package.nix b/pkgs/by-name/so/sonora/package.nix
index b66e3a4966f3..097e0377a773 100644
--- a/pkgs/by-name/so/sonora/package.nix
+++ b/pkgs/by-name/so/sonora/package.nix
@@ -32,7 +32,7 @@
   nix-update-script,
   writableTmpDirAsHomeHook,
   apple-sdk_15,
-  rustPackages_1_100,
+  rustPlatform,
   cacert,
 }:
 
@@ -68,8 +68,7 @@ let
       } "$@"
   '';
 in
-# Sonora uses std::mem::DropGuard, stabilized in Rust 1.100
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
   # Required due to tests
   __darwinAllowLocalNetworking = true;
