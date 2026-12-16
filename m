From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] gopher64: unpin rustPackages_1_100
Date: Wed, 16 Dec 2026 19:03:09 +0000
Message-ID: <603347.patch.6f08dbad266f@nixpkgs.nixlore.dev>
In-Reply-To: <603347@nixpkgs.nixlore.dev>
References: <603347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603347/commits/6f08dbad266fbb1421200da2a4a58336e3f9bc68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopher64/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index bd19e86047cf..0bc569251261 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  rustPackages_1_100,
+  rustPlatform,
 
   # nativeBuildInputs
   cargo-bundle,
@@ -21,11 +21,6 @@
   # nativeInstallCheckInputs
   versionCheckHook,
 }:
-
-let
-  # Cargo.toml has rust-version = "1.100.0"
-  inherit (rustPackages_1_100) rustPlatform;
-in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "gopher64";
   version = "1.2.2";
