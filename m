From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] font-smc-suruma: use installFonts
Date: Fri, 25 Dec 2026 22:58:03 +0000
Message-ID: <607428.patch.a36a747775b7@nixpkgs.nixlore.dev>
In-Reply-To: <607428@nixpkgs.nixlore.dev>
References: <607428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607428/commits/a36a747775b74b10bf491bf1e26107a6c86f2492
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/font-smc-suruma/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fo/font-smc-suruma/package.nix b/pkgs/by-name/fo/font-smc-suruma/package.nix
index 2cdc0eabc408..82fbea40b816 100644
--- a/pkgs/by-name/fo/font-smc-suruma/package.nix
+++ b/pkgs/by-name/fo/font-smc-suruma/package.nix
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
     description = "Suruma is a traditional orthography font designed by Suresh P. Maintained by SMC";
