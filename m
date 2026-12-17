From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] firefly-iii: 6.7.15 -> 6.7.21
Date: Thu, 17 Dec 2026 22:19:59 +0000
Message-ID: <603969.patch.24d666e95732@nixpkgs.nixlore.dev>
In-Reply-To: <603969@nixpkgs.nixlore.dev>
References: <603969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603969/commits/24d666e9573246deaf24a3805a81dd2f9b65fd77
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also moved php from v8.5 -> v8.6

(cherry picked from commit be331e44b016db97d7e03773ef2dbd2e4f1691ac)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 36655e415405..a614f4f18158 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -6,14 +6,14 @@
   nodejs-slim,
   fetchNpmDeps,
   buildPackages,
-  php85,
+  php86,
   nixosTests,
   nix-update-script,
   dataDir ? "/var/lib/firefly-iii",
 }:
 let
-  php = php85;
-  version = "6.7.15";
+  php = php86;
+  version = "6.7.21";
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
@@ -21,7 +21,7 @@ let
     inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
-    hash = "sha256-3QaDC0UcV5E3oHEZMXHWTdc0vGOxWDmcWG/zQDqvJ9s=";
+    hash = "sha256-dao9nbrUqvsqY9ErHmHDJ4/RWSsgu65IoBsNqYMbGuA=";
   };
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -33,7 +33,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "firefly-iii";
     repo = "firefly-iii";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4MnoWUMfBdiS2/a/OyKCJwrRQLz1VhCu0ByQoUg9Ws4=";
+    hash = "sha256-IpVcHL+c2a2dog6O5OMIHHBnhDjHW1rnibOGZAPXkME=";
   };
 
   buildInputs = [ php ];
@@ -51,13 +51,13 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname src version;
     composerStrictValidation = true;
     strictDeps = true;
-    vendorHash = "sha256-b7rKtGEQxQvbF2p4uduEd/cN8z2muLGGosYlKqnib+4=";
+    vendorHash = "sha256-oZIvYuwWPCIalpmm96mKMNpTdpzh/KmQ8vQ/rwn771k=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
-    hash = "sha256-I7O/2E13z3tekFNthf5y0we2vwcGB/gpw2+tfySZ6sM=";
+    hash = "sha256-9luIwkkmMdFoEdBjL+lRot/dqBPGFlMcXx1lLqB8n6k=";
   };
 
   preInstall = ''
