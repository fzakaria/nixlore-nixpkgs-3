From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefly-iii: 6.7.15 -> 6.7.20
Date: Thu, 17 Dec 2026 12:26:50 +0000
Message-ID: <603663.patch.c8ced88d9cbd@nixpkgs.nixlore.dev>
In-Reply-To: <603663@nixpkgs.nixlore.dev>
References: <603663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603663/commits/c8ced88d9cbd60e5adc55dda571186df98fa7a9b
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefly-iii/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 36655e415405..ffeb7afbebfb 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -13,7 +13,7 @@
 }:
 let
   php = php85;
-  version = "6.7.15";
+  version = "6.7.20";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-3QaDC0UcV5E3oHEZMXHWTdc0vGOxWDmcWG/zQDqvJ9s=";
+    hash = "sha256-P78wVl24FzXB/rPdy77qoeCJCaxImFCio/sP4M3kfJo=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MnoWUMfBdiS2/a/OyKCJwrRQLz1VhCu0ByQoUg9Ws4=";
+    hash = "sha256-6ScUHgEhai9iTF+ez7aZ5DXnjvfCWCZF8+/bu+uk90c=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-b7rKtGEQxQvbF2p4uduEd/cN8z2muLGGosYlKqnib+4=";
+    vendorHash = "sha256-EuRntbXorubmipCvVIWv3n6gxMyNgThcyskxjBkX6y8=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-I7O/2E13z3tekFNthf5y0we2vwcGB/gpw2+tfySZ6sM=";
+    hash = "sha256-kU2/Yws8dZbXUdaKbUI2muc3VZaEyKUwrtFn9IauzYM=";
   };
 
   preInstall = ''
