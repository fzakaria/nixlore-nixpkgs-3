From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] libglycin: 2.2.3 -> 2.2.6
Date: Thu, 10 Dec 2026 21:53:05 +0000
Message-ID: <600515.patch.686c059545f2@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/686c059545f2280e3ca47c9e16b31af11366b3e0
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215305.tdwArb31hH6mrTrzpQocLz0sUmHrOWUJiJRHrldxgro@z>

https://gitlab.gnome.org/GNOME/glycin/-/compare/2.2.3...2.2.6
---
 pkgs/by-name/li/libglycin/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index e9e6554fd0f9..069c2e589f55 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -31,7 +31,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "libglycin";
-  version = "2.2.3";
+  version = "2.2.6";
 
   outputs = [
     "out"
@@ -43,12 +43,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/glycin/${lib.versions.majorMinor finalAttrs.version}/glycin-${finalAttrs.version}.tar.xz";
-    hash = "sha256-p2d3ZEL84f6nvaAXi0xEPSQcM6xy4O+DxuBsrqqn2fo=";
+    hash = "sha256-ahFKoRF+wte9V4yM79I12ZMwTe39GmJXXcMb6aFGt5E=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-S0jj5wtrtwmlZcGXQd6FZMBOTb1Lto5Tj4+lsavZUTg=";
+    hash = "sha256-wp/KZSiTdw3vJDZwh8UpvuJRXu/9vpCC/J3q0HhIa6c=";
   };
 
   nativeBuildInputs = [
