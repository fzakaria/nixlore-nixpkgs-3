From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] garamond-libre: use installFonts, finalAttrs
Date: Fri, 18 Dec 2026 23:03:10 +0000
Message-ID: <604439.patch.09f3f648b787@nixpkgs.nixlore.dev>
In-Reply-To: <604439@nixpkgs.nixlore.dev>
References: <604439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604439/commits/09f3f648b787f046742ab1719d4d66e7c182ece9
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/garamond-libre/package.nix | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ga/garamond-libre/package.nix b/pkgs/by-name/ga/garamond-libre/package.nix
index 8f365e65b53b..fc5cf7584732 100644
--- a/pkgs/by-name/ga/garamond-libre/package.nix
+++ b/pkgs/by-name/ga/garamond-libre/package.nix
@@ -2,25 +2,20 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "garamond-libre";
   version = "1.4";
 
   src = fetchzip {
-    url = "https://github.com/dbenjaminmiller/garamond-libre/releases/download/${version}/garamond-libre_${version}.zip";
+    url = "https://github.com/dbenjaminmiller/garamond-libre/releases/download/${finalAttrs.version}/garamond-libre_${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-cD/JMICtb6MPIUcWs2VOTHnb/05ma0/KKtPyR4oJlIc=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/dbenjaminmiller/garamond-libre";
@@ -29,4 +24,4 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.x11;
     platforms = lib.platforms.all;
   };
-}
+})
