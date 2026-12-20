From: "whispers" <vcs@whispers.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] gopher64: unpin rustPackages_1_100
Date: Sun, 20 Dec 2026 21:33:52 +0000
Message-ID: <605228.patch.2cffed0ed073@nixpkgs.nixlore.dev>
In-Reply-To: <605228@nixpkgs.nixlore.dev>
References: <605228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605228/commits/2cffed0ed07310440f92f32273de051b9e36c9ab
X-GitHub-Login: whispersofthedawn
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
