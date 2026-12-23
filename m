From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdevelop: 5.6.289 -> 5.7.290
Date: Wed, 23 Dec 2026 08:18:39 +0000
Message-ID: <606314.patch.1233b2628a66@nixpkgs.nixlore.dev>
In-Reply-To: <606314@nixpkgs.nixlore.dev>
References: <606314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606314/commits/1233b2628a66aa7c7fd168104d62a56e302c0c1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdevelop/darwin.nix  | 2 +-
 pkgs/by-name/gd/gdevelop/linux.nix   | 2 +-
 pkgs/by-name/gd/gdevelop/package.nix | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gd/gdevelop/darwin.nix b/pkgs/by-name/gd/gdevelop/darwin.nix
index ba48888e3f54..1932aacd0fb6 100644
--- a/pkgs/by-name/gd/gdevelop/darwin.nix
+++ b/pkgs/by-name/gd/gdevelop/darwin.nix
@@ -18,7 +18,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}-universal-mac.zip";
-    hash = "sha256-R5qXxBoA4E39vQdaU6m8Efk8eUoJ05crYwk6aHlE9Ho=";
+    hash = "sha256-j3VSoH5TGZkHgoLVQXHQdHXKF5MGBNsuL3CgGjsiAyM=";
   };
 
   sourceRoot = ".";
diff --git a/pkgs/by-name/gd/gdevelop/linux.nix b/pkgs/by-name/gd/gdevelop/linux.nix
index 96a20c3aa9a8..48a52d2698fe 100644
--- a/pkgs/by-name/gd/gdevelop/linux.nix
+++ b/pkgs/by-name/gd/gdevelop/linux.nix
@@ -13,7 +13,7 @@ let
     if stdenv.hostPlatform.system == "x86_64-linux" then
       fetchurl {
         url = "https://github.com/4ian/GDevelop/releases/download/v${version}/GDevelop-5-${version}.AppImage";
-        hash = "sha256-tj/cwFZmpwyK35FVltCcTPqZBEllNe6GtdZftagz5Zo=";
+        hash = "sha256-cWkXIBf5GD6IlTNghqxP36ufc/QCg6xLIvDPeVaAEbU=";
       }
     else
       throw "${pname}-${version} is not supported on ${stdenv.hostPlatform.system}";
diff --git a/pkgs/by-name/gd/gdevelop/package.nix b/pkgs/by-name/gd/gdevelop/package.nix
index aa9e59d6ac10..0f77d961ad7f 100644
--- a/pkgs/by-name/gd/gdevelop/package.nix
+++ b/pkgs/by-name/gd/gdevelop/package.nix
@@ -4,7 +4,7 @@
   callPackage,
 }:
 let
-  version = "5.6.289";
+  version = "5.7.290";
   pname = "gdevelop";
   meta = {
     description = "Graphical Game Development Studio";
