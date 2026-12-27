From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tempora_lgc: use installFonts, refactor
Date: Sun, 27 Dec 2026 22:57:30 +0000
Message-ID: <608257.patch.fa9b8b6ae45b@nixpkgs.nixlore.dev>
In-Reply-To: <608257@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257/commits/fa9b8b6ae45b222f0b2cd7403d38fd70ca4553b3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempora_lgc/package.nix | 29 ++++++++++++++-----------
 1 file changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
index 017bfe8cecb4..f95bed1c8033 100644
--- a/pkgs/by-name/te/tempora_lgc/package.nix
+++ b/pkgs/by-name/te/tempora_lgc/package.nix
@@ -1,9 +1,12 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
-let
+stdenvNoCC.mkDerivation {
+  name = "tempora-lgc";
+
   srcs = [
     (fetchurl {
       url = "http://www.ttfotf.com/download-font/tempora-lgc-unicode-bold-italic.otf";
@@ -22,20 +25,20 @@ let
       sha256 = "0iwa8wyydcpjss6d1jy4jibqxpvzph4vmaxwwmndpsqy1fz64y9i";
     })
   ];
-  nativeBuildInputs = [
-  ];
-in
-stdenv.mkDerivation {
-  name = "tempora-lgc";
-  inherit nativeBuildInputs;
-  inherit srcs;
-  installPhase = ''
-    mkdir -p "$out/share/fonts/opentype/public"
-    cp ${toString srcs} "$out/share/fonts/opentype/public"
+
+  dontUnpack = true;
+
+  preInstall = ''
+    for src in "''${srcs[@]}"; do
+      cp "$src" "$(stripHash "$src")"
+    done
   '';
+
+  nativeBuildInputs = [ installFonts ];
+
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "1kwj31cjgdirqvh6bxs4fnvvr1ppaz6z8w40kvhkivgs69jglmzw";
+  outputHash = "sha256-oFKMLz+rosPxOfo2aI+wl91W45CnQpEEWEIWbyr5wiA=";
 
   meta = {
     description = "Tempora font";
