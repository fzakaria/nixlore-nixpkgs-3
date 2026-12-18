From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ttf-indic: use installFonts, finalAttrs
Date: Fri, 18 Dec 2026 22:57:53 +0000
Message-ID: <604438.patch.631ff920d7bd@nixpkgs.nixlore.dev>
In-Reply-To: <604438@nixpkgs.nixlore.dev>
References: <604438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604438/commits/631ff920d7bd4ba22558983cf548a330b69e892f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-indic/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/tt/ttf-indic/package.nix b/pkgs/by-name/tt/ttf-indic/package.nix
index 0e2b5c04c5bb..262a8840d619 100644
--- a/pkgs/by-name/tt/ttf-indic/package.nix
+++ b/pkgs/by-name/tt/ttf-indic/package.nix
@@ -2,24 +2,19 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "ttf-indic";
   version = "0.2";
 
   src = fetchurl {
-    url = "https://laban.lysator.liu.se/pub/void-ppc-sources/indic-otf-${version}/indic-otf-${version}.tar.gz";
+    url = "https://laban.lysator.liu.se/pub/void-ppc-sources/indic-otf-${finalAttrs.version}/indic-otf-${finalAttrs.version}.tar.gz";
     hash = "sha256-ZFmg1JanAf3eeF7M+yohrXYSUb0zLgNSFldEMzkhXnI=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m444 -Dt $out/share/fonts/truetype OpenType/*.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.indlinux.org/wiki/index.php/Downloads";
@@ -28,4 +23,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ lib.maintainers.akssri ];
     platforms = lib.platforms.all;
   };
-}
+})
