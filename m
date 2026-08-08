From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/45] copperhound: 1.0.2 -> 1.0.3
Date: Sat, 08 Aug 2026 19:58:47 +0000
Message-ID: <550583.patch.7377b44747a9@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/7377b44747a9e5883312aff4b5e002db1f62d676
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/BenTheCyberOne/Copperhound/blob/refs/tags/v1.0.3/CHANGELOG.md
---
 pkgs/by-name/co/copperhound/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/co/copperhound/package.nix b/pkgs/by-name/co/copperhound/package.nix
index 35ecd2c089f6..64e86b72a8f3 100644
--- a/pkgs/by-name/co/copperhound/package.nix
+++ b/pkgs/by-name/co/copperhound/package.nix
@@ -11,12 +11,12 @@
 }:
 
 let
-  version = "1.0.2";
+  version = "1.0.3";
   src = fetchFromGitHub {
     owner = "BenTheCyberOne";
     repo = "Copperhound";
     tag = "v${version}";
-    hash = "sha256-tzEvmwG/lboKK79x64yY6HUHfmCEEFzqQvmB4FuI/7Y=";
+    hash = "sha256-lc6Oh8T4eCnOmbsDorWJevhyxp8VrSJ0JL//nI012hE=";
   };
 
   web = buildNpmPackage {
@@ -25,7 +25,7 @@ let
 
     sourceRoot = "${src.name}/web";
 
-    npmDepsHash = "sha256-wNVW1I8nG3rJuHaWHTRVhxrhEW/wy7Vh6tOHEPSAqHY=";
+    npmDepsHash = "sha256-6wjWNkfQyztZZ2Qh6dM4eAi1AZQbAwttRPZhglCl0mw=";
 
     installPhase = ''
       runHook preInstall
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   __structuredAttrs = true;
 
-  cargoHash = "sha256-LBjLlfpShiDeWljaTn1m7be6yRTaCafC/u6+Z477Y6w=";
+  cargoHash = "sha256-BAPE1LGGuVwy7TOnvS7wwX+yVh/5UTdajeT91OdLmp8=";
 
   nativeBuildInputs = [
     makeWrapper
