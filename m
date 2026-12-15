From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] firefly-iii: 6.7.15 -> 6.7.19
Date: Tue, 15 Dec 2026 15:34:23 +0000
Message-ID: <602815.patch.f55e1e25fdfe@nixpkgs.nixlore.dev>
In-Reply-To: <602815@nixpkgs.nixlore.dev>
References: <602815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602815/commits/f55e1e25fdfe0947ff3e9e196b2f16725f34bfd5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 36655e415405..256dd0df050e 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   php = php85;
-  version = "6.7.15";
+  version = "6.7.19";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-3QaDC0UcV5E3oHEZMXHWTdc0vGOxWDmcWG/zQDqvJ9s=";
+    hash = "sha256-eC3WSXPKzR5/fN6Rc7UqXs3a3Ej7JLke2vwYgf2eQ9Q=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MnoWUMfBdiS2/a/OyKCJwrRQLz1VhCu0ByQoUg9Ws4=";
+    hash = "sha256-7K8JFScQH1O3o83iPipNVsVhsqD1gyw29RoXH0GyIVs=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-b7rKtGEQxQvbF2p4uduEd/cN8z2muLGGosYlKqnib+4=";
+    vendorHash = "sha256-EdrJAIu4GGgQcdQbg6HPDlwRXTvy9swUXAv+tCV+JM4=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-I7O/2E13z3tekFNthf5y0we2vwcGB/gpw2+tfySZ6sM=";
+    hash = "sha256-JCZAWuSfIqrXLp0pK7oobCB4mVj0FEtuaNUr6GGmF6s=";
   };
 
   preInstall = ''
