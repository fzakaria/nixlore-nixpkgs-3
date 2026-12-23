From: "Thierry Delafontaine" <delafthi@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencode: 2.6.6 -> 2.6.7
Date: Wed, 23 Dec 2026 08:55:21 +0000
Message-ID: <606322.patch.eae24f4df144@nixpkgs.nixlore.dev>
In-Reply-To: <606322@nixpkgs.nixlore.dev>
References: <606322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606322/commits/eae24f4df14444fd1e704d53dcc59895124395c6
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v2.6.7
Diff: https://github.com/anomalyco/opencode/compare/v2.6.6...v2.6.7
---
 pkgs/by-name/op/opencode-desktop/package.nix | 4 +---
 pkgs/by-name/op/opencode/package.nix         | 4 ++--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index b9307356da19..aac4aeba4926 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -162,7 +162,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = opencode.src;
   sourceRoot = "${opencode.src.name}/packages/desktop";
 
-  cargoHash = "sha256-QihiECzna19h7SqhFNuKFw7W8L5M3gXu+GMfg56TycA=";
+  cargoHash = "sha256-0JNXE0KtXzThEn54+XV6t/MLteNsAQ+VUGAnyRqMnko=";
 
   cargoBuildFlags = [
     "-p"
@@ -215,8 +215,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     OPENCODE_RUNE_VERSION = finalAttrs.version;
     OPENCODE_RUNE_BUILD_CHANNEL = "stable";
-    # Match the bundled CLI's prod channel without moving existing service config or TUI state.
-    OPENCODE_RUNE_SERVICE_FILE = "service-prod.json";
     # Use thin LTO + 16 CGUs so local Nix builds don't require fat-LTO's ~10+ GB single-rustc RAM.
     CARGO_PROFILE_RELEASE_LTO = "thin";
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "16";
diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index c4b72a614813..509436e7133c 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -73,7 +73,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "opencode";
-  version = "2.6.6";
+  version = "2.6.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "anomalyco";
     repo = "opencode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-auOGbFQFl1APLnj6zF1GBdrsuwi7ee1/k46HgS/+O/4=";
+    hash = "sha256-pkiPyOek0zTL6rzXarDC2mvJOozJckXx/H6IpHxELoc=";
   };
 
   postPatch =
