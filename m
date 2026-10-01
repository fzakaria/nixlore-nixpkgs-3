From: "Izuna Seikatsu" <izuna.seikatsu@ccbluex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] liquidlauncher-unwrapped: 0.7.1 -> 0.8.0
Date: Thu, 01 Oct 2026 16:19:14 +0000
Message-ID: <569083.patch.a6d4676be371@nixpkgs.nixlore.dev>
In-Reply-To: <569083@nixpkgs.nixlore.dev>
References: <569083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569083/commits/a6d4676be371502716d884649ef2dddb17af0b66
X-GitHub-Login: 1zun4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (gemini-4-neon)
---
 .../li/liquidlauncher-unwrapped/package.nix    | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
index 01f9e27d7cc9..7e1d1b336795 100644
--- a/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/li/liquidlauncher-unwrapped/package.nix
@@ -17,13 +17,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liquidlauncher-unwrapped";
-  version = "0.7.1";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "CCBlueX";
     repo = "LiquidLauncher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hwNXrC3Zg0uOZiS124FSiv3X5EgB8d44vL9ypjQdt9k=";
+    hash = "sha256-veC4m6Kg0fftWJt7xbZClsiNvViioPbQM2qdjRYt1HY=";
   };
 
   node_modules = stdenv.mkDerivation {
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     buildPhase = ''
       runHook preBuild
 
+      cd ui
       bun install \
         --cpu="*" \
         --frozen-lockfile \
@@ -60,21 +61,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postInstall
     '';
 
-    outputHash = "sha256-jjB2Sc5i6JLO2rtyoefrz3rd/zukO+2xlCi3p6cDFVc=";
+    outputHash = "sha256-tPPiPDS+m7qb4VsJUcxuBxFNQipZz6lE4cnvfyX/eIA=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
 
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = finalAttrs.cargoRoot;
-  cargoHash = "sha256-TGIue9NkgF2X7uDbrhrpyGag2vNdsjzOmLURzVS6Ghw=";
+  buildAndTestSubdir = "crates/launcher";
+  cargoHash = "sha256-P2jmBok9RgpazgQIcTerjCD+vVwClrQhaHkFvxoMA6A=";
 
   __structuredAttrs = true;
 
   postPatch = ''
-    cp -r ${finalAttrs.node_modules}/node_modules .
-    chmod -R +w node_modules
-    patchShebangs --build node_modules
+    cp -r ${finalAttrs.node_modules}/node_modules ui/
+    chmod -R +w ui/node_modules
+    patchShebangs --build ui/node_modules
   '';
 
   # Updater artifacts need upstream's signing key
