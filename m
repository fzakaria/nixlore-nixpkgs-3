From: "nwevlt" <envie.rose@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cosmic-ext-applet-minimon: 1.2.0 -> 1.3.0
Date: Sat, 26 Dec 2026 23:21:40 +0000
Message-ID: <607809.patch.24b8fb9d4e51@nixpkgs.nixlore.dev>
In-Reply-To: <607809@nixpkgs.nixlore.dev>
References: <607809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607809/commits/24b8fb9d4e519cd9a97163f75a3f608e31c25548
X-GitHub-Login: nwevlt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add fontconfig and open-sans to buildInputs to fix a failing UI layout
test during build process (preview was 136px instead of 144px).

https://github.com/cosmic-ext-orbit/cosmic-ext-applet-minimon/releases/tag/v1.3.0

Signed-off-by: nwevlt <envie.rose@tutamail.com>
---
 .../co/cosmic-ext-applet-minimon/package.nix   | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
index 7d6c0412758a..fb6b0ee47ed5 100644
--- a/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
+++ b/pkgs/by-name/co/cosmic-ext-applet-minimon/package.nix
@@ -7,19 +7,21 @@
   libcosmicAppHook,
   autoAddDriverRunpath,
   nix-update-script,
+  makeFontsConf,
+  open-sans,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cosmic-ext-applet-minimon";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
-    owner = "cosmic-utils";
+    owner = "cosmic-ext-orbit";
     repo = "cosmic-ext-applet-minimon";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ZLyjcn+h/IUXEMbTvbyKI7Qt5YRNBxUXV/7OHRsHLU=";
+    hash = "sha256-gujXyzoaCv6BhyhxNTog+b32jkm/E05rSmvBkGg+zxM=";
   };
 
-  cargoHash = "sha256-MF5XK9U1Dj5IdC8Pd6W+8GPWvEhusO+MacMutEnaymk=";
+  cargoHash = "sha256-xQwNOjB6nL4dmcsEDsXliMhnhAa2Bv1ZUInhiOINE3g=";
 
   nativeBuildInputs = [
     just
@@ -30,6 +32,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   dontUseJustBuild = true;
   dontUseJustCheck = true;
 
+  preCheck = ''
+    export FONTCONFIG_FILE=${makeFontsConf { fontDirectories = [ open-sans ]; }}
+  ''; # Layout test gets 136px instead of 144px in the sandbox (fonts?)
+
   justFlags = [
     "--set"
     "prefix"
@@ -42,9 +48,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    changelog = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-minimon/releases/tag/v${finalAttrs.version}";
     description = "COSMIC applet for displaying CPU/Memory/Network/Disk/GPU usage in the Panel or Dock";
-    homepage = "https://github.com/cosmic-utils/cosmic-ext-applet-minimon";
+    homepage = "https://github.com/cosmic-ext-orbit/cosmic-ext-applet-minimon";
     license = lib.licenses.gpl3Only;
     mainProgram = "cosmic-ext-applet-minimon";
     maintainers = with lib.maintainers; [ HeitorAugustoLN ];
