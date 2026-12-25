From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] luculent: use installFonts
Date: Fri, 25 Dec 2026 23:29:59 +0000
Message-ID: <607438.patch.e0e1e0ca9e61@nixpkgs.nixlore.dev>
In-Reply-To: <607438@nixpkgs.nixlore.dev>
References: <607438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607438/commits/e0e1e0ca9e61c1cdba467853171293092ff3131e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luculent/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/lu/luculent/package.nix b/pkgs/by-name/lu/luculent/package.nix
index 69cefbb0d815..5e1c2ced6b25 100644
--- a/pkgs/by-name/lu/luculent/package.nix
+++ b/pkgs/by-name/lu/luculent/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -13,14 +14,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-6NxLnTBnvHmTUTFa2wW0AuKPEbCqzaWQyiFVnF0sBqU=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Luculent font";
