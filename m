From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pelican-panel: change stdenvNoCC.mkDerivation to cleaner php85.buildComposerProject2
Date: Fri, 11 Dec 2026 10:11:41 +0000
Message-ID: <600723.patch.7676b85ff3d1@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/7676b85ff3d17043d9b20aad0e3d8f6752c3fa6c
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-panel/package.nix | 24 +----------------------
 1 file changed, 1 insertion(+), 23 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index f9935c3ec203..cc105dac4ac8 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -5,14 +5,11 @@
   lib,
   nodejs,
   php85,
-  php85Packages,
-  stdenvNoCC,
   yarnConfigHook,
-  nix-update-script,
   dataDir ? "/var/lib/pelican-panel",
   enablePlugins ? false,
 }:
-stdenvNoCC.mkDerivation (finalAttrs: {
+php85.buildComposerProject2 (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "pelican-panel";
@@ -25,26 +22,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-dcKw8pEfLNj0twWbmTykag7GNAJuTmLehaXpgwvJcaQ=";
   };
 
-  buildInputs = [ php85 ];
-
   nativeBuildInputs = [
     nodejs
-    php85.composerHooks2.composerInstallHook
-    php85Packages.composer
     yarnConfigHook
   ];
 
-  composerVendor = php85.mkComposerVendor {
-    inherit (finalAttrs)
-      name
-      pname
-      src
-      version
-      vendorHash
-      ;
-    strictDeps = true;
-  };
-
   vendorHash = "sha256-tGdFsF4ONYpQH8AfVrBfBPMMzS8n6Cdm12iw9Iy9U+M=";
 
   # Disable plugin page until support is added in NixOS module
@@ -79,10 +61,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   passthru = {
     php = php85;
-    updateScript = nix-update-script {
-      extraArgs = [ "--version=unstable" ];
-    };
-
     tests = {
       inherit (nixosTests) pelican-panel;
     };
