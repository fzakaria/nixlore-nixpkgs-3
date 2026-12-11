From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pelican-panel: 1.0.0-rc.5 -> 1.0.0
Date: Fri, 11 Dec 2026 10:11:42 +0000
Message-ID: <600723.patch.755392c5ad7b@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/755392c5ad7b2ce722c78c5c7232adbd0a68740f
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pelican-panel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pelican-panel/package.nix b/pkgs/by-name/pe/pelican-panel/package.nix
index cc105dac4ac8..b4711aea9f64 100644
--- a/pkgs/by-name/pe/pelican-panel/package.nix
+++ b/pkgs/by-name/pe/pelican-panel/package.nix
@@ -13,13 +13,13 @@ php85.buildComposerProject2 (finalAttrs: {
   name = "${finalAttrs.pname}-${finalAttrs.version}";
 
   pname = "pelican-panel";
-  version = "1.0.0-rc.5";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "pelican";
     repo = "panel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dcKw8pEfLNj0twWbmTykag7GNAJuTmLehaXpgwvJcaQ=";
+    hash = "sha256-7NXqwQ1LDf5LCrmewV2y5+yFSQTtolH9O80SKqmTtF0=";
   };
 
   nativeBuildInputs = [
@@ -27,7 +27,7 @@ php85.buildComposerProject2 (finalAttrs: {
     yarnConfigHook
   ];
 
-  vendorHash = "sha256-tGdFsF4ONYpQH8AfVrBfBPMMzS8n6Cdm12iw9Iy9U+M=";
+  vendorHash = "sha256-GfAHR3M7ufotPL3JKa2GNiiSqt6JvY6ly2HnWwWqor0=";
 
   # Disable plugin page until support is added in NixOS module
   patches = lib.optional (!enablePlugins) ./disable-plugin-page.patch;
