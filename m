From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/23] nautilus: 51.1 -> 51.2
Date: Thu, 10 Dec 2026 21:53:21 +0000
Message-ID: <600515.patch.ebe4e74e3e28@nixpkgs.nixlore.dev>
In-Reply-To: <600515@nixpkgs.nixlore.dev>
References: <600515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600515/commits/ebe4e74e3e288a9ddc0ecd1cc1925d3731cf2c3f
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210215321.DE74J9SyjMnbGLM3UEfqHC0VEEmAJGbI7I7Tf1WwX0c@z>

https://gitlab.gnome.org/GNOME/nautilus/-/compare/51.1...51.2
---
 pkgs/by-name/na/nautilus/package.nix | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index aee80e18b6e7..a4b448912d24 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   meson,
   ninja,
   pkg-config,
@@ -46,7 +45,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nautilus";
-  version = "51.1";
+  version = "51.2";
 
   outputs = [
     "out"
@@ -56,26 +55,12 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/nautilus/${lib.versions.major finalAttrs.version}/nautilus-${finalAttrs.version}.tar.xz";
-    hash = "sha256-pwO8FS0Y0WHZ2rlX4jkKNuYka7XCTeexXJYk/PovKBY=";
+    hash = "sha256-EeN4REHNWaRpa0ftRY3dqs9bG2FvcWhtZzj9uqSAnbE=";
   };
 
   patches = [
     # Allow changing extension directory using environment variable.
     ./extension_dir.patch
-
-    # Required for the next patch to apply
-    (fetchpatch {
-      name = "remove-unused-headers-in-nautilus-file-operations.patch";
-      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/d50d83122c512a5b2bbe31f1ca23e1ef2d777182.patch";
-      includes = [ "src/nautilus-file-operations.c" ];
-      hash = "sha256-JFBAg3TQlt048GxatCYJGtd/AXKQBSOBswFW0aPZm+I=";
-    })
-    # https://gitlab.gnome.org/GNOME/nautilus/-/merge_requests/2179
-    (fetchpatch {
-      name = "CVE-2026-111802.patch";
-      url = "https://gitlab.gnome.org/GNOME/nautilus/-/commit/0aa4ddabb73287612c3effa3b84955e0afca2e14.patch";
-      hash = "sha256-mWRAtldofAzIm/OVocFUC2VnlO3k19xhZeHKN/1pEZ4=";
-    })
   ];
 
   nativeBuildInputs = [
