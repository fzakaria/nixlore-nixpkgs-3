From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vaultwarden: 1.37.5 -> 1.38.0
Date: Mon, 21 Dec 2026 06:35:51 +0000
Message-ID: <605359.patch.2a6755b6dddb@nixpkgs.nixlore.dev>
In-Reply-To: <605359@nixpkgs.nixlore.dev>
References: <605359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605359/commits/2a6755b6dddb0de11107b3c2c83db8790ff5af44
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dani-garcia/vaultwarden/compare/1.37.5...1.38.0

Changelog: https://github.com/dani-garcia/vaultwarden/releases/tag/1.38.0
(cherry picked from commit 5794f7332265f3c8c35286c883627a9a96d5182d)
---
 pkgs/by-name/va/vaultwarden/package.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/va/vaultwarden/package.nix b/pkgs/by-name/va/vaultwarden/package.nix
index 9506e779fe8c..eb6a746e0fc6 100644
--- a/pkgs/by-name/va/vaultwarden/package.nix
+++ b/pkgs/by-name/va/vaultwarden/package.nix
@@ -6,13 +6,14 @@
   fetchFromGitHub,
   nixosTests,
   pkg-config,
-  openssl,
+  aws-lc,
   zstd,
   libiconv,
   dbBackend ? "sqlite_system",
   libmysqlclient,
   libpq,
   sqlite,
+  cacert,
 }:
 
 let
@@ -21,23 +22,23 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vaultwarden";
-  version = "1.37.5";
+  version = "1.38.0";
 
   src = fetchFromGitHub {
     owner = "dani-garcia";
     repo = "vaultwarden";
     tag = finalAttrs.version;
-    hash = "sha256-7r4vTThc98coMIOxPA61X/A8pLiAfPVJxJlWQY8yELw=";
+    hash = "sha256-zjAPuUouwPKx/EhV90UmYSUEaGHbk0I2NS43PqWOqEY=";
   };
 
-  cargoHash = "sha256-onyxPAt3bVsF9Zj0Z+rnXoUA0NQLabYxxGqzhnVHz/E=";
+  cargoHash = "sha256-Rb3S3BsrcKqHijFr/aYTcpzMRPnqFgCdbO8Df/Czzys=";
 
   # used for "Server Installed" version in admin panel
   env.VW_VERSION = finalAttrs.version;
 
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
-    openssl
+    aws-lc
     zstd
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -49,6 +50,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildFeatures = dbBackend;
 
+  nativeCheckInputs = [
+    cacert
+  ];
+
   passthru = {
     inherit webvault;
     tests = nixosTests.vaultwarden;
