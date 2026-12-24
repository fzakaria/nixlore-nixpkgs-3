From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-smc-keraleeyam: use installFonts
Date: Thu, 24 Dec 2026 13:42:42 +0000
Message-ID: <606920.patch.8182fbcb7961@nixpkgs.nixlore.dev>
In-Reply-To: <606920@nixpkgs.nixlore.dev>
References: <606920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606920/commits/8182fbcb79617c525d71e61fd631392a56c24309
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-keraleeyam/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
index ddf9bc7f0a03..b3a9495e9072 100644
--- a/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
+++ b/pkgs/by-name/fo/font-smc-keraleeyam/package.nix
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
     description = "Traditional-style Malayalam typeface designed by K H Hussain. This is the last version maintained by SMC";
