From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] protonmail-export: migrate to fetchGoModules
Date: Tue, 15 Dec 2026 01:12:56 +0000
Message-ID: <602594.patch.7fca064f6a66@nixpkgs.nixlore.dev>
In-Reply-To: <602594@nixpkgs.nixlore.dev>
References: <602594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602594/commits/7fca064f6a66587062a6f2f2f6b45edff3d99814
X-GitHub-Login: ethancedwards8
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
