From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] lact: modernize
Date: Wed, 23 Dec 2026 19:21:37 +0000
Message-ID: <606584.patch.ece0327e01e7@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584/commits/ece0327e01e7a80f8fe9123915e771b6e9da9c12
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.6)
---
 pkgs/by-name/la/lact/package.nix | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
index 6d48ab6788a3..36213e2c71e5 100644
--- a/pkgs/by-name/la/lact/package.nix
+++ b/pkgs/by-name/la/lact/package.nix
@@ -7,7 +7,6 @@
   adwaita-icon-theme,
   bashNonInteractive,
   clinfo,
-  gdk-pixbuf,
   gtk4,
   libadwaita,
   libdisplay-info,
@@ -18,14 +17,17 @@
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
@@ -47,14 +49,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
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
@@ -103,19 +101,28 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   preFixup = ''
     gappsWrapperArgs+=(
-      --prefix PATH : "${lib.makeBinPath [ vulkan-tools ]}"
       --prefix XDG_DATA_DIRS : "${adwaita-icon-theme}/share"
     )
   '';
 
-  passthru.updateScript = nix-update-script { };
-  passthru.tests = {
-    inherit (nixosTests) lact;
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
+  versionCheckProgram = writeShellScript "lact-version-check" ''
+    "$1" cli --version
+  '';
+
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
