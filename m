From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsync2: move libgcrypt to propagatedBuildInputs
Date: Fri, 18 Dec 2026 18:19:11 +0000
Message-ID: <604337.patch.43fae21d4bf3@nixpkgs.nixlore.dev>
In-Reply-To: <604337@nixpkgs.nixlore.dev>
References: <604337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604337/commits/43fae21d4bf3178b01ad37d4309e08e70db2976f
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

appimageupdate fails without libgcrypt, which is only needed as a dependency of zsync2.
---
 pkgs/by-name/ap/appimageupdate/package.nix | 3 ---
 pkgs/by-name/zs/zsync2/package.nix         | 5 ++++-
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ap/appimageupdate/package.nix b/pkgs/by-name/ap/appimageupdate/package.nix
index 1ffd5111dd79..892128c1438e 100644
--- a/pkgs/by-name/ap/appimageupdate/package.nix
+++ b/pkgs/by-name/ap/appimageupdate/package.nix
@@ -2,13 +2,11 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   pkg-config,
   qt5,
   zsync2,
   libcpr,
-  libgcrypt,
   libappimage,
   argagg,
   nlohmann_json,
@@ -46,7 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     zsync2
     libcpr
-    libgcrypt
     libappimage
     argagg
     nlohmann_json
diff --git a/pkgs/by-name/zs/zsync2/package.nix b/pkgs/by-name/zs/zsync2/package.nix
index ead4189ad33a..fd0a8e171181 100644
--- a/pkgs/by-name/zs/zsync2/package.nix
+++ b/pkgs/by-name/zs/zsync2/package.nix
@@ -33,8 +33,11 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  buildInputs = [
+  propagatedBuildInputs = [
     libgcrypt
+  ];
+
+  buildInputs = [
     libcpr
     libargs
     zlib
