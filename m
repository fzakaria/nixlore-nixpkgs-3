From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tempora_lgc: use installFonts
Date: Sun, 27 Dec 2026 22:57:30 +0000
Message-ID: <608257.patch.afc242583828@nixpkgs.nixlore.dev>
In-Reply-To: <608257@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257/commits/afc2425838285297d9dc4914b3bc2bbae77d902b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempora_lgc/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
index 017bfe8cecb4..bb454e82cb1b 100644
--- a/pkgs/by-name/te/tempora_lgc/package.nix
+++ b/pkgs/by-name/te/tempora_lgc/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  installFonts,
 }:
 let
   srcs = [
@@ -22,17 +23,13 @@ let
       sha256 = "0iwa8wyydcpjss6d1jy4jibqxpvzph4vmaxwwmndpsqy1fz64y9i";
     })
   ];
-  nativeBuildInputs = [
-  ];
 in
 stdenv.mkDerivation {
   name = "tempora-lgc";
-  inherit nativeBuildInputs;
   inherit srcs;
-  installPhase = ''
-    mkdir -p "$out/share/fonts/opentype/public"
-    cp ${toString srcs} "$out/share/fonts/opentype/public"
-  '';
+
+  nativeBuildInputs = [ installFonts ];
+
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "1kwj31cjgdirqvh6bxs4fnvvr1ppaz6z8w40kvhkivgs69jglmzw";
