From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-smc-meera: use installFonts
Date: Thu, 24 Dec 2026 13:49:27 +0000
Message-ID: <606923.patch.2ede2f91bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <606923@nixpkgs.nixlore.dev>
References: <606923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606923/commits/2ede2f91bfbe520dcee7797ffa594901c7fdfa70
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224134927.u6RIKCD3gF0xHhNmxrf_UpLc8lts-JIAkQ-7WWQsekU@z>

---
 pkgs/by-name/fo/font-smc-meera/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-meera/package.nix b/pkgs/by-name/fo/font-smc-meera/package.nix
index 6340c3bacd74..766ed69010f5 100644
--- a/pkgs/by-name/fo/font-smc-meera/package.nix
+++ b/pkgs/by-name/fo/font-smc-meera/package.nix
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
     description = "Meera font is a Malayalam font designed by Hussain K H and maintained by Swathanthra Malayalam Computing project. This is a comprehensive Malayalam font with 1000+ glyphs for all common Malayalam ligatures. Maintained by SMC";
