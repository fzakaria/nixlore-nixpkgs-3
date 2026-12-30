From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] font-smc-raghumalayalamsans: use installFonts
Date: Wed, 30 Dec 2026 22:59:17 +0000
Message-ID: <609599.patch.1aed58399303@nixpkgs.nixlore.dev>
In-Reply-To: <609599@nixpkgs.nixlore.dev>
References: <609599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609599/commits/1aed583993038951c0c6d57de9503047b8f58b17
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230225917.3X2esy3qjsljOfxfMl9EvpgE-umSGwjQl2LQ8_xxp4M@z>

---
 .../by-name/fo/font-smc-raghumalayalamsans/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
index 23fdfe57b8e2..956ed7fa53a0 100644
--- a/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
+++ b/pkgs/by-name/fo/font-smc-raghumalayalamsans/package.nix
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
     description = "A collaborative effort of Hussain K H, Prof. R. K. Joshi (TypeFont Design Director), Mr. Rajith Kumar K. M. (TypeFont Designer), assisted by Mr. Nirmal Biswas, Ms. Jui Mhatre and Ms. Supriya Kharkar at C-DAC Mumbai. This is the last version maintained by SMC";
