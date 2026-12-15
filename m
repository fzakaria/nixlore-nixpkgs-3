From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vector: 0.63.0 -> 0.64.0
Date: Tue, 15 Dec 2026 00:43:11 +0000
Message-ID: <602588.patch.cb3aa684d064@nixpkgs.nixlore.dev>
In-Reply-To: <602588@nixpkgs.nixlore.dev>
References: <602588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602588/commits/cb3aa684d06445a7b3dfaa1754b98ad3d3dac60f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vectordotdev/vector/compare/v0.63.0...v0.64.0

Changelog: https://github.com/vectordotdev/vector/releases/tag/v0.64.0
---
 pkgs/by-name/ve/vector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index c989eb6c674a..1b4d1f7761d1 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -31,13 +31,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "vector";
-  version = "0.63.0";
+  version = "0.64.0";
 
   src = fetchFromGitHub {
     owner = "vectordotdev";
     repo = "vector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZlfIWwRgPgHR8+55AVEF2k+BvO2DylUoWuFHMS+0q8c=";
+    hash = "sha256-y98i6tmhWrKO1/TVaVRu+aGW/WSsSbaAuvGDa0Aox/A=";
   };
 
   cargoPatches = [
@@ -52,7 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./mongodb-metrics-system-ca.patch
   ];
 
-  cargoHash = "sha256-sEnps6rqW5as6oxdTyId4mgYiJyerYRbuqQeOpJYN1I=";
+  cargoHash = "sha256-uPTYbq9wrao44nG1cLisllDxfyPoy6MkS4RP9UdNMMw=";
 
   # cargo-auditable passes Vector's aws-config feature to vdev, which has no such feature.
   auditable = false;
