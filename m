From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tempora_lgc: use finalAttrs
Date: Sun, 27 Dec 2026 22:57:31 +0000
Message-ID: <608257.patch.e35076ffae05@nixpkgs.nixlore.dev>
In-Reply-To: <608257@nixpkgs.nixlore.dev>
References: <608257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608257/commits/e35076ffae05c513334ad08d7c0222d23f1dc4ca
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempora_lgc/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/tempora_lgc/package.nix b/pkgs/by-name/te/tempora_lgc/package.nix
index bb454e82cb1b..6e353fe90464 100644
--- a/pkgs/by-name/te/tempora_lgc/package.nix
+++ b/pkgs/by-name/te/tempora_lgc/package.nix
@@ -4,7 +4,9 @@
   fetchurl,
   installFonts,
 }:
-let
+stdenv.mkDerivation (finalAttrs: {
+  name = "tempora-lgc";
+
   srcs = [
     (fetchurl {
       url = "http://www.ttfotf.com/download-font/tempora-lgc-unicode-bold-italic.otf";
@@ -23,10 +25,7 @@ let
       sha256 = "0iwa8wyydcpjss6d1jy4jibqxpvzph4vmaxwwmndpsqy1fz64y9i";
     })
   ];
-in
-stdenv.mkDerivation {
-  name = "tempora-lgc";
-  inherit srcs;
+
 
   nativeBuildInputs = [ installFonts ];
 
@@ -39,4 +38,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2;
     maintainers = [ lib.maintainers.raskin ];
   };
-}
+})
