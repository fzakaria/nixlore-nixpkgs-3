From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lact: modernize
Date: Wed, 23 Dec 2026 19:21:37 +0000
Message-ID: <606584.patch.3c5bd87de7f3@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/3c5bd87de7f3f371a024147b832e816edfd24d95
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/la/lact/package.nix | 30 ++++++++++++++++--------------
 1 file changed, 16 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 6314bd5b2566..f45c9724ba73 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -6,7 +6,6 @@
   wrapGAppsHook4,
   bashNonInteractive,
   clinfo,
-  gdk-pixbuf,
   gtk4,
   libadwaita,
   libdisplay-info,
@@ -17,14 +16,17 @@
   nix-update-script,
   nixosTests,
   hwdata,
-  fuse3,
   autoAddDriverRunpath,
+  versionCheckHook,
+  writeShellScript,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lact";
   version = "0.10.2";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "ilya-zlobintsev";
     repo = "LACT";
@@ -46,14 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
-    gdk-pixbuf
     gtk4
     libadwaita
     libdisplay-info
     libdrm
-    vulkan-tools
-    hwdata
-    fuse3
   ];
 
   preBuild = ''
@@ -100,20 +98,24 @@ rustPlatform.buildRustPackage (finalAttrs: {
     make install-resources DESTDIR= PREFIX=$out
   '';
 
-  preFixup = ''
-    gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ vulkan-tools ]}"
-    )
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgram = writeShellScript "lact-version-check" ''
+    "$1" cli --version
   '';
 
-  passthru.updateScript = nix-update-script { };
-  passthru.tests = {
-    inherit (nixosTests) lact;
+  versionCheckProgramArg = "${placeholder "out"}/bin/lact";
+
+  passthru = {
+    tests = { inherit (nixosTests) lact; };
+    updateScript = nix-update-script { };
   };
 
   meta = {
-    description = "Linux GPU Configuration Tool for AMD and NVIDIA";
+    description = "Linux GPU configuration and monitoring tool";
     homepage = "https://github.com/ilya-zlobintsev/LACT";
+    changelog = "https://github.com/ilya-zlobintsev/LACT/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       atemu
