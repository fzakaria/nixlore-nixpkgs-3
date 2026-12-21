From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] hexfiend: modernize
Date: Mon, 21 Dec 2026 07:47:44 +0000
Message-ID: <605373.patch.c9d74c6fa967@nixpkgs.nixlore.dev>
In-Reply-To: <605373@nixpkgs.nixlore.dev>
References: <605373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605373/commits/c9d74c6fa967f5dbea766b9a1b9b0f6d687b8785
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/he/hexfiend/package.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hexfiend/package.nix b/pkgs/by-name/he/hexfiend/package.nix
index c3baca911c16..63edc12f6da6 100644
--- a/pkgs/by-name/he/hexfiend/package.nix
+++ b/pkgs/by-name/he/hexfiend/package.nix
@@ -9,20 +9,27 @@
 let
   urlSuffix = version: if lib.versions.patch == 0 then lib.versions.majorMinor version else version;
 in
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "hexfiend";
   version = "2.17.1";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchurl {
-    url = "https://github.com/HexFiend/HexFiend/releases/download/v${version}/Hex_Fiend_${urlSuffix version}.dmg";
+    url = "https://github.com/HexFiend/HexFiend/releases/download/v${finalAttrs.version}/Hex_Fiend_${urlSuffix finalAttrs.version}.dmg";
     hash = "sha256-QpGmpxDpdS+sJtsNtp0VSAd9WJXaZiKTH4yDsDK8FSk=";
   };
 
   sourceRoot = "Hex Fiend.app";
   nativeBuildInputs = [ undmg ];
   installPhase = ''
+    runHook preInstall
+
     mkdir -p "$out/Applications/Hex Fiend.app"
     cp -R . "$out/Applications/Hex Fiend.app"
+
+    runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script { };
@@ -36,4 +43,4 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [ eliandoran ];
     platforms = lib.platforms.darwin;
   };
-}
+})
