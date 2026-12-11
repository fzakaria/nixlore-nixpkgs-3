From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pelican-panel: change stedenvNoCC.mkDerivation to cleaner php85.buildComposerProject2
Date: Fri, 11 Dec 2026 10:11:41 +0000
Message-ID: <600723.patch.f535cdd29b24@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/f535cdd29b2403fc76ef91db4ea9c3212b68847d
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211101141.ZlxhQfJwZXwPmKqiEWGW0DFENmPdHxUh_YQDhQBXoFY@z>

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
