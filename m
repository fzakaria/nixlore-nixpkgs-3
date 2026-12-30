From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.6.7 -> 2.7.0
Date: Wed, 30 Dec 2026 17:28:36 +0000
Message-ID: <609510.patch.8f12bc19e79e@nixpkgs.nixlore.dev>
In-Reply-To: <609510@nixpkgs.nixlore.dev>
References: <609510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609510/commits/8f12bc19e79e7dc5088f2bd2975d86cb14e368f9
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.7.0
Diff: https://github.com/anomalyco/opencode/compare/v2.6.7...v2.7.0
---
 pkgs/by-name/op/opencode-desktop/package.nix | 4 +++-
 pkgs/by-name/op/opencode/package.nix         | 6 +++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index aac4aeba4926..61ee9d2177c9 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -1,6 +1,7 @@
 {
   alsa-lib,
   at-spi2-core,
+  aws-lc,
   cairo,
   cacert,
   cctools,
@@ -162,7 +163,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = opencode.src;
   sourceRoot = "${opencode.src.name}/packages/desktop";
 
-  cargoHash = "sha256-0JNXE0KtXzThEn54+XV6t/MLteNsAQ+VUGAnyRqMnko=";
+  cargoHash = "sha256-ibELQ3gVLJycMhbNxwTm+GCtVoYXWQIEmyiIIPw5FA4=";
 
   cargoBuildFlags = [
     "-p"
@@ -197,6 +198,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    aws-lc
     sqlite
     zstd
   ]
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 509436e7133c..f61c8b3b247a 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.6.7";
+  version = "2.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pkiPyOek0zTL6rzXarDC2mvJOozJckXx/H6IpHxELoc=";
+    hash = "sha256-sQaMx1kDdsgA6WiDwSWCKtsgCSXv9OT1Go6NlZ7Uoic=";
   };
 
   postPatch =
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   bunDeps = fetchBunDeps {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-7kLQ0Jzj/itC3SIMnw899GAYEfnXFN37RNgq3cadj7g=";
+    hash = "sha256-aEsbJM4EUfXPP/6xcPBx76epvyfXAU/CDGGL6di0xms=";
   };
 
   nativeBuildInputs = [
