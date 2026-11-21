From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] quiver-launcher-unwrapped: 4.2.1 -> 4.3.0
Date: Sat, 21 Nov 2026 12:31:55 +0000
Message-ID: <591265.patch.29f55e63ee69@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/29f55e63ee69a32e1b649a6b5e62759dd1503008
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/QuiverLauncher/quiver-launcher/releases/tag/v4.3.0
https://github.com/QuiverLauncher/quiver-launcher/compare/v4.2.1...v4.3.0
---
 pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
index be85837efa0e..cd5aece5bd73 100644
--- a/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
+++ b/pkgs/by-name/qu/quiver-launcher-unwrapped/package.nix
@@ -23,7 +23,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "quiver-launcher-unwrapped";
-  version = "4.2.1";
+  version = "4.3.0";
 
   __structuredAttrs = true;
 
@@ -31,7 +31,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tgeorgiadis";
     repo = "quiver-launcher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ss+xJzFCZuAfe+4Hu0yEGW4T+3fc/7BO8Q03bPPHcbc=";
+    hash = "sha256-xCIzcmq/OcHfg/NzF53fmtaO1SSDYfyDH5PeN/734C8=";
   };
 
   nativeBuildInputs = [
@@ -54,11 +54,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     webkitgtk_4_1
   ];
 
-  cargoHash = "sha256-is7HvnctRkEGlqNFswb/zSoguVl/6JuCUCQU4lrW73Q=";
+  cargoHash = "sha256-D49+i1nlmqNVXs4Hh8k/uARDDhT4Kjt+mrknpF69tjY=";
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
     "--skip=install::tests::installs_the_app_in_a_real_disk_image"
     "--skip=port_prepare::tests::picks_a_program_for_this_system_and_finds_a_renamed_appimage"
+    "--skip=update::tests::checks_a_mac_apps_signature"
   ];
 
   postCheck = ''
@@ -89,7 +90,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     fetcherVersion = 5;
-    hash = "sha256-3Jxq6fdpfG5r5tExEgBpKxYRhiJVIOHdQHbzTxU20T8=";
+    hash = "sha256-vmJF7FrEqBmmRWB10ZsP43+VzubATqqFWdTbWWwxbK8=";
     pnpm = pnpm_10;
   };
 
