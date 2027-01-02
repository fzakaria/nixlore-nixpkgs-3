From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mago: 1.66.3 -> 1.74.1
Date: Sat, 02 Jan 2027 13:14:15 +0000
Message-ID: <610548.patch.35d8dd924c76@nixpkgs.nixlore.dev>
In-Reply-To: <610548@nixpkgs.nixlore.dev>
References: <610548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610548/commits/35d8dd924c76b0f7e904fc5ae000d1f8b6ab52ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b3d82ebed85dd2c69d54fb05fd19293a37283ea9)
---
 pkgs/by-name/ma/mago/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ma/mago/package.nix b/pkgs/by-name/ma/mago/package.nix
index 3dfa7c0042fd..2415106437cb 100644
--- a/pkgs/by-name/ma/mago/package.nix
+++ b/pkgs/by-name/ma/mago/package.nix
@@ -3,33 +3,29 @@
   lib,
   rustPackages_1_100,
   fetchFromGitHub,
+  aws-lc,
   gitMinimal,
   installShellFiles,
   pkg-config,
-  openssl,
+  rust-jemalloc-sys,
   zstd,
   versionCheckHook,
 }:
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mago";
-  version = "1.66.3";
+  version = "1.74.1";
   __darwinAllowLocalNetworking = true;
 
   src = fetchFromGitHub {
     owner = "carthage-software";
     repo = "mago";
     tag = finalAttrs.version;
-    hash = "sha256-1CFCmTsQ6Uu4vfvj7Vqf+y/RijhKHL+sYPLXT38Bijk=";
+    hash = "sha256-vX4dsIqq9FlH76J84ouMiD9Hx2QTsYiSvuDdLSso/lw=";
     forceFetchGit = true; # Does not download all files otherwise
   };
 
-  cargoHash = "sha256-isOc5BWgzcQFcQwOOwVjswTvQYilbRG8NxIs3f89eX4=";
-
-  env = {
-    # Get openssl-sys to use pkg-config
-    OPENSSL_NO_VENDOR = 1;
-  };
+  cargoHash = "sha256-YL/QrXevsz02/0v2B8Mwdz7IeeVM3KZ8NicXeCQ5gZQ=";
 
   nativeBuildInputs = [
     installShellFiles
@@ -37,8 +33,11 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    openssl
+    aws-lc
     zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    rust-jemalloc-sys
   ];
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
