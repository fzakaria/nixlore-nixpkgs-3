From: "Pradyuman Vig" <me@pmn.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hasklig: 1.1 -> 1.2
Date: Sun, 20 Dec 2026 11:57:37 +0000
Message-ID: <605044.patch.3c2a1add4fcc@nixpkgs.nixlore.dev>
In-Reply-To: <605044@nixpkgs.nixlore.dev>
References: <605044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605044/commits/3c2a1add4fcc5ab9978d368f489f1dc96f83ab3c
X-GitHub-Login: pradyuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hasklig/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ha/hasklig/package.nix b/pkgs/by-name/ha/hasklig/package.nix
index 8bdb1a962a12..b820c20f4d01 100644
--- a/pkgs/by-name/ha/hasklig/package.nix
+++ b/pkgs/by-name/ha/hasklig/package.nix
@@ -2,31 +2,31 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "hasklig";
-  version = "1.1";
+  version = "1.2";
 
   src = fetchzip {
-    url = "https://github.com/i-tu/Hasklig/releases/download/${version}/Hasklig-${version}.zip";
+    url = "https://github.com/i-tu/Hasklig/releases/download/v${finalAttrs.version}/Hasklig-${finalAttrs.version}.zip";
     stripRoot = false;
-    hash = "sha256-jsPQtjuegMePt4tB1dZ9mq15LSxXBYwtakbq4od/sko=";
+    hash = "sha256-FiOx9yKv0+B4DBT5tzkyoz4fXfJshV5eai3uG0oGi5Y=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/opentype *.otf
-
-    runHook postInstall
+  preInstall = ''
+    rm -r __MACOSX
   '';
 
   meta = {
+    changelog = "https://github.com/i-tu/Hasklig/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/i-tu/Hasklig";
     description = "Font with ligatures for Haskell code based off Source Code Pro";
     license = lib.licenses.ofl;
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ davidrusu ];
   };
-}
+})
