From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadlock-mod-manager: unpin pnpm_11_27_0
Date: Tue, 29 Dec 2026 12:14:53 +0000
Message-ID: <608906.patch.d8b1cfc8d98d@nixpkgs.nixlore.dev>
In-Reply-To: <608906@nixpkgs.nixlore.dev>
References: <608906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608906/commits/d8b1cfc8d98d01f5989c74435c7227f3e3ddedee
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 pkgs/by-name/de/deadlock-mod-manager/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/de/deadlock-mod-manager/package.nix b/pkgs/by-name/de/deadlock-mod-manager/package.nix
index 6e2e47a14ab4..3ce01f28fce7 100644
--- a/pkgs/by-name/de/deadlock-mod-manager/package.nix
+++ b/pkgs/by-name/de/deadlock-mod-manager/package.nix
@@ -7,7 +7,7 @@
   cargo-tauri,
   cef-binary,
   nodejs,
-  pnpm_11_27_0,
+  pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
   pkg-config,
@@ -114,7 +114,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     rustPlatform.cargoSetupHook
     nodejs
     pnpmConfigHook
-    pnpm_11_27_0
+    pnpm_11
     pkg-config
     protobuf
     wrapGAppsHook3
@@ -169,7 +169,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       version
       src
       ;
-    pnpm = pnpm_11_27_0;
+    pnpm = pnpm_11;
     fetcherVersion = 4;
     sourceRoot = "source";
     hash = "sha256-qgT14GNFoBCNMOIUWkmcuTYyMJ2nPtpuZ/+VNB2YwC8=";
@@ -207,14 +207,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "cef"
     "--config"
     "src-tauri/tauri.cef.conf.json"
+    # The CEF lockfile pins older Rust crates than the npm packages
+    "--ignore-version-mismatches"
   ];
 
   env = {
     VITE_API_URL = "https://api.deadlockmods.app";
   }
   // lib.optionalAttrs withCef {
-    # Makes tauri-cli skip its npm/Rust version check, as when run via pnpm upstream
-    npm_config_user_agent = "pnpm/${pnpm_11_27_0.version} npm/? node/v${nodejs.version} linux x64";
     CEF_PATH = "${cefDist}";
   };
 
