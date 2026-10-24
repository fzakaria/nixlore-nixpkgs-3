From: "Alex Epelde" <alex@epelde.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] pari: modernise
Date: Sat, 24 Oct 2026 20:03:21 +0000
Message-ID: <578481.patch.8e3eaa73fbff@nixpkgs.nixlore.dev>
In-Reply-To: <578481@nixpkgs.nixlore.dev>
References: <578481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578481/commits/8e3eaa73fbff88d66d16f21a008794d36abbd82f
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

notably, turn on `strictDeps` and `enableParallelBuilding`
---
 pkgs/by-name/pa/pari/package.nix | 29 +++++++++++++++++++----------
 1 file changed, 19 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 4f0c3f7f6f8c..58bf0c87100f 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -13,15 +13,18 @@
 
 assert withThread -> libpthread-stubs != null;
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "pari";
   version = "2.17.3";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchurl {
     urls = [
-      "https://pari.math.u-bordeaux.fr/pub/pari/unix/${pname}-${version}.tar.gz"
+      "https://pari.math.u-bordeaux.fr/pub/pari/unix/pari-${finalAttrs.version}.tar.gz"
       # old versions are at the url below
-      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor version}/${pname}-${version}.tar.gz"
+      "https://pari.math.u-bordeaux.fr/pub/pari/OLD/${lib.versions.majorMinor finalAttrs.version}/pari-${finalAttrs.version}.tar.gz"
     ];
     hash = "sha256-jZxPzVhMRo0n4PI8NoNlhyhEUglMSxxATCDEuBBGLcs=";
   };
@@ -29,26 +32,32 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gmp
     libx11
-    perl
     readline
-    texliveBasic
   ]
   ++ lib.optionals withThread [
     libpthread-stubs
   ];
 
+  nativeBuildInputs = [
+    perl
+    texliveBasic
+  ];
+
+  preConfigure = ''
+    export LD=$CC
+  '';
+
   configureScript = "./Configure";
+
   configureFlags = [
     "--with-gmp=${lib.getDev gmp}"
     "--with-readline=${lib.getDev readline}"
   ]
   ++ lib.optional withThread "--mt=pthread";
 
-  preConfigure = ''
-    export LD=$CC
-  '';
+  enableParallelBuilding = true;
 
-  makeFlags = [ "all" ];
+  buildFlags = [ "all" ];
 
   meta = {
     homepage = "http://pari.math.u-bordeaux.fr";
@@ -82,4 +91,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     mainProgram = "gp";
   };
-}
+})
