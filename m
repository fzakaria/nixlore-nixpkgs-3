From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] theano: use installFonts, finalAttrs
Date: Mon, 21 Dec 2026 21:34:17 +0000
Message-ID: <605724.patch.aacf474a6749@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/aacf474a6749457ddb86193ec0085fcabc6953a3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/theano/package.nix | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/th/theano/package.nix b/pkgs/by-name/th/theano/package.nix
index 972924099bf8..2d474a958b0c 100644
--- a/pkgs/by-name/th/theano/package.nix
+++ b/pkgs/by-name/th/theano/package.nix
@@ -2,27 +2,24 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "theano";
   version = "2.0";
 
   src = fetchzip {
-    url = "https://github.com/akryukov/theano/releases/download/v${version}/theano-${version}.otf.zip";
+    url = "https://github.com/akryukov/theano/releases/download/v${finalAttrs.version}/theano-${finalAttrs.version}.otf.zip";
     stripRoot = false;
     hash = "sha256-9wnwHcRHB+AToOvGwZSXvHkQ8hqMd7Sdl26Ty/IwbPw=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    mkdir -p $out/share/fonts/opentype
-    mkdir -p $out/share/doc/${pname}-${version}
-    cp *.otf $out/share/fonts/opentype
-    cp *.txt $out/share/doc/${pname}-${version}
-
-    runHook postInstall
+  postInstall = ''
+    mkdir -p $out/share/doc/theano-${finalAttrs.version}
+    cp *.txt $out/share/doc/theano-${finalAttrs.version}
   '';
 
   meta = {
@@ -35,4 +32,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
   };
-}
+})
