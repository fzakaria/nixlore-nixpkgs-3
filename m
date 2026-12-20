From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nacelle: use finalAttrs
Date: Sun, 20 Dec 2026 00:51:33 +0000
Message-ID: <604871.patch.57a278ab1b88@nixpkgs.nixlore.dev>
In-Reply-To: <604871@nixpkgs.nixlore.dev>
References: <604871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604871/commits/57a278ab1b88b3bf30bd8f2d1df3299a2017ad34
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nacelle/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/na/nacelle/package.nix b/pkgs/by-name/na/nacelle/package.nix
index 00b774fa738e..beda83c7ea7e 100644
--- a/pkgs/by-name/na/nacelle/package.nix
+++ b/pkgs/by-name/na/nacelle/package.nix
@@ -5,16 +5,14 @@
   installFonts,
 }:
 
-let
-  majorVersion = "1";
-  minorVersion = "00";
-in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "nacelle";
-  version = "${majorVersion}.${minorVersion}";
+  version = "1.00";
 
   src = fetchzip {
-    url = "https://dotcolon.net/files/fonts/nacelle_${majorVersion}${minorVersion}.zip";
+    url = "https://dotcolon.net/files/fonts/nacelle_${
+      lib.replaceStrings [ "." ] [ "" ] finalAttrs.version
+    }.zip";
     hash = "sha256-e4QsPiyfWEAYHWdwR3CkGc2UzuA3hZPYYlWtIubY0Oo=";
     stripRoot = false;
   };
@@ -28,4 +26,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ minijackson ];
     license = lib.licenses.ofl;
   };
-}
+})
