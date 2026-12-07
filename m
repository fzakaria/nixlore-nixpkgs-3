From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/48] protonmail-export: migrate to fetchGoModules
Date: Mon, 07 Dec 2026 12:51:10 +0000
Message-ID: <598753.patch.8cfdb085a4f4@nixpkgs.nixlore.dev>
In-Reply-To: <598753@nixpkgs.nixlore.dev>
References: <598753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598753/commits/8cfdb085a4f4419aded6e1e2ef1bd1bd7829f0e5
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pr/protonmail-export/package.nix | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/protonmail-export/package.nix b/pkgs/by-name/pr/protonmail-export/package.nix
index 918c17a023d1..0367a554208f 100644
--- a/pkgs/by-name/pr/protonmail-export/package.nix
+++ b/pkgs/by-name/pr/protonmail-export/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  buildGoModule,
+  fetchGoModules,
 
   cmake,
   curl,
@@ -28,16 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-ZYUqbxT9Aq3iaXdaCag4xstbrm9z9X435zm/Qz8OOyM=";
   };
 
-  goModules =
-    (buildGoModule {
-      inherit (finalAttrs) pname src version;
-      sourceRoot = "${finalAttrs.src.name}/go-lib";
-      vendorHash = "sha256-jtrfxKPFTiowllHDR7fo8GaeyhcPxAAXehBTk4bXKn8=";
+  goModules = fetchGoModules {
+    inherit (finalAttrs) pname src version;
+    sourceRoot = "${finalAttrs.src.name}/go-lib";
+    hash = "sha256-jtrfxKPFTiowllHDR7fo8GaeyhcPxAAXehBTk4bXKn8=";
 
-      nativeBuildInputs = [ unzip ];
+    nativeBuildInputs = [ unzip ];
 
-      proxyVendor = true;
-    }).goModules;
+    proxyVendor = true;
+  };
 
   postPatch = ''
     echo "" > vcpkg/scripts/buildsystems/vcpkg.cmake
