From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] cargo-binstall: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:58 +0000
Message-ID: <605228.patch.399e9962cb59@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/399e9962cb596fc8571ebd2c192dbd97a6750418
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-binstall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-binstall/package.nix b/pkgs/by-name/ca/cargo-binstall/package.nix
index a35129748b36..12c413243d33 100644
--- a/pkgs/by-name/ca/cargo-binstall/package.nix
+++ b/pkgs/by-name/ca/cargo-binstall/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  rustPackages_1_100,
+  rustPlatform,
   fetchFromGitHub,
   pkg-config,
   aws-lc,
@@ -12,7 +12,7 @@
   versionCheckHook,
 }:
 
-rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-binstall";
   version = "1.30.0";
 
