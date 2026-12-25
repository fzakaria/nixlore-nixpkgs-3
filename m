From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] f1_8: use installFonts
Date: Fri, 25 Dec 2026 23:37:21 +0000
Message-ID: <607445.patch.5072b7d817ac@nixpkgs.nixlore.dev>
In-Reply-To: <607445@nixpkgs.nixlore.dev>
References: <607445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607445/commits/5072b7d817ac37eea6e7e2cc74f52d7f9d77b9af
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f1/f1_8/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/f1/f1_8/package.nix b/pkgs/by-name/f1/f1_8/package.nix
index 27cf648ee65a..b66e2729ff35 100644
--- a/pkgs/by-name/f1/f1_8/package.nix
+++ b/pkgs/by-name/f1/f1_8/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 let
@@ -19,13 +20,7 @@ stdenvNoCC.mkDerivation {
     extension = "zip";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://dotcolon.net/font/f1_8/";
