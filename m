From: "iHsin" <sun@ihsin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.12.0 -> 0.14.1
Date: Tue, 29 Dec 2026 22:58:09 +0000
Message-ID: <609189.patch.e78f5f2e2185@nixpkgs.nixlore.dev>
In-Reply-To: <609189@nixpkgs.nixlore.dev>
References: <609189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609189/commits/e78f5f2e2185cc1a6b00535e82bccd23829086dc
X-GitHub-Login: Itsusinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Antigravity (gemini-4-neon)
---
 pkgs/by-name/cl/clash-rs/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 85af076f57c0..4721afca446e 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -5,7 +5,6 @@
   aws-lc,
   sqlite,
   zstd,
-  protobuf,
   versionCheckHook,
   cmake,
   pkg-config,
@@ -16,13 +15,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.12.0";
+  version = "0.14.1";
 
   src = fetchFromGitHub {
-    owner = "Watfaq-legacy";
+    owner = "oxi-proxy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FH0Y8KzAEYX4pJs19ycxGfMS6pY/Ln0NbsxAvBxBCz0=";
+    hash = "sha256-N+cT5CNZqVM4YMXLjxfrV4XhbQWrjs96kQpmYEyo+ew=";
   };
 
   patches = [
@@ -30,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./skip-npm-ci.patch
   ];
 
-  cargoHash = "sha256-RNtseWMb9AXLiV2eoGjjrA2swV+QDm617+Ynxplcu7k=";
+  cargoHash = "sha256-W3ai9GeRyjfC4rfcawQZATi3zRFvRAIpOYM1or7mysg=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
     sourceRoot = "${finalAttrs.src.name}/clash-dashboard";
-    hash = "sha256-qqPp+AA+UTXczM42q3yxUkYb96H9cfCaBVGMI+Zn2vU=";
+    hash = "sha256-dK9R0Vvrax2mCT5GOryAqdNpT5VJ7ZZo118ByGTCzdw=";
   };
 
   npmRoot = "clash-dashboard";
@@ -56,7 +55,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeInstallCheckInputs = [
-    protobuf
     versionCheckHook
   ];
 
@@ -88,7 +86,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   meta = {
     description = "Custom protocol, rule based network proxy software";
-    homepage = "https://github.com/Watfaq-legacy/clash-rs";
+    homepage = "https://docs.oxi-proxy.dev/clash/";
+    changelog = "https://github.com/oxi-proxy/clash-rs/releases/tag/v${finalAttrs.version}";
     mainProgram = "clash";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ aaronjheng ];
