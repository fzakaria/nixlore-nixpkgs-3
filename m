From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quiver-launcher-unwrapped: 4.3.0 -> 4.4.0
Date: Thu, 24 Dec 2026 14:40:03 +0000
Message-ID: <606939.patch.9f0f603bd40b@nixpkgs.nixlore.dev>
In-Reply-To: <606939@nixpkgs.nixlore.dev>
References: <606939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606939/commits/9f0f603bd40be300f0b9d96c05ade2c91db884ce
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tgeorgiadis/quiver-launcher/compare/v4.3.0...v4.4.0
Changelog: https://github.com/tgeorgiadis/quiver-launcher/releases/tag/v4.4.0
---
 .../qu/quiver-launcher-unwrapped/package.nix     | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index cd5aece5bd73..053598dcf328 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -14,7 +14,7 @@
   nodejs,
   pkg-config,
   pnpmConfigHook,
-  pnpm_10,
+  pnpm_12,
   rustPlatform,
   webkitgtk_4_1,
   wrapGAppsHook3,
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quiver-launcher-unwrapped";
-  version = "4.3.0";
+  version = "4.4.0";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tgeorgiadis";
     repo = "quiver-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-xCIzcmq/OcHfg/NzF53fmtaO1SSDYfyDH5PeN/734C8=";
+    hash = "sha256-p7SdDPm3roOACPc8VM2UgmHmFXshHDz54U3UU5Euo8M=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +40,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     nodejs
     pkg-config
     pnpmConfigHook
-    pnpm_10
+    pnpm_12
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ];
 
@@ -54,7 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-D49+i1nlmqNVXs4Hh8k/uARDDhT4Kjt+mrknpF69tjY=";
+  cargoHash = "sha256-DbSYQmk7ukQvzOdgo5zmxFCOWhluRnkTDwIo53m3PiI=";
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=install::tests::installs_the_app_in_a_real_disk_image"
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postCheck = ''
-    pnpm test
+    NODE_OPTIONS=--no-experimental-webstorage pnpm test
   '';
 
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
@@ -90,8 +90,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-vmJF7FrEqBmmRWB10ZsP43+VzubATqqFWdTbWWwxbK8=";
-    pnpm = pnpm_10;
+    hash = "sha256-mvrbjJy2G+sTGKJ0SRgGY8RDiT0HOzaOuq+p9djqtYY=";
+    pnpm = pnpm_12;
   };
 
   passthru.updateScript = nix-update-script { };
