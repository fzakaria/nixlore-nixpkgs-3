From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pelican-panel: 1.0.0-rc.5 -> 1.0.0
Date: Fri, 11 Dec 2026 10:11:42 +0000
Message-ID: <600723.patch.6d512b2aad51@nixpkgs.nixlore.dev>
In-Reply-To: <600723@nixpkgs.nixlore.dev>
References: <600723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600723/commits/6d512b2aad5119f18673045d47cda81fe7bb7a88
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211101142._6A6JeBvpOyWBbJb5GAchy9UNM5zVrFjj6UFXQg8uhE@z>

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
