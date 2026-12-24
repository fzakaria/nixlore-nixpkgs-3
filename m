From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-smc-manjari: use installFonts
Date: Thu, 24 Dec 2026 13:46:19 +0000
Message-ID: <606921.patch.cf9fd401c6d4@nixpkgs.nixlore.dev>
In-Reply-To: <606921@nixpkgs.nixlore.dev>
References: <606921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606921/commits/cf9fd401c6d4e7b325a58d959de8e8796a816093
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-manjari/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-manjari/package.nix b/pkgs/by-name/fo/font-smc-manjari/package.nix
index 3479933c2e74..e4f63e00d053 100644
--- a/pkgs/by-name/fo/font-smc-manjari/package.nix
+++ b/pkgs/by-name/fo/font-smc-manjari/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -19,14 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    find . -name "*.otf" -exec install -Dm644 {} -t "$out/share/fonts/opentype" \;
-    find . -name "*.ttf" -exec install -Dm644 {} -t "$out/share/fonts/truetype" \;
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "This is a multipurpose font suitable for body and titles. This font is available in regular, bold, thin style variants. The glyph shapes follow a spiral theme, true to the beautiful curves of Malayalam. The font has comprehensive glyph set including all widely used ligatures. Designed by Santhosh Thottingal. Maintained by SMC";
