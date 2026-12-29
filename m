From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fraunces: use installFonts, finalAttrs
Date: Tue, 29 Dec 2026 22:53:54 +0000
Message-ID: <609187.patch.45e6fe3a5a6a@nixpkgs.nixlore.dev>
In-Reply-To: <609187@nixpkgs.nixlore.dev>
References: <609187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609187/commits/45e6fe3a5a6a89332dcdabb5baf105e4f7cd4992
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/fraunces/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/fr/fraunces/package.nix b/pkgs/by-name/fr/fraunces/package.nix
index c54fb24d04d8..9a13e91db8d1 100644
--- a/pkgs/by-name/fr/fraunces/package.nix
+++ b/pkgs/by-name/fr/fraunces/package.nix
@@ -1,26 +1,25 @@
 {
+  installFonts,
   lib,
   stdenvNoCC,
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fraunces";
   version = "1.000";
 
   src = fetchzip {
-    url = "https://github.com/undercasetype/Fraunces/releases/download/${version}/UnderCaseType_Fraunces_${version}.zip";
+    url = "https://github.com/undercasetype/Fraunces/releases/download/${finalAttrs.version}/UnderCaseType_Fraunces_${finalAttrs.version}.zip";
     hash = "sha256-hu2G4Fs2I3TMEy/EBFnc88Pv3c8Mpc5rm3OwVvol7gQ=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    install -Dm644 */static/otf/*.otf -t $out/share/fonts/opentype
-    install -Dm644 */static/ttf/*.ttf */*.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Display, “Old Style” soft-serif typeface inspired by early 20th century typefaces";
@@ -29,4 +28,4 @@ stdenvNoCC.mkDerivation rec {
     maintainers = [ ];
     platforms = lib.platforms.all;
   };
-}
+})
