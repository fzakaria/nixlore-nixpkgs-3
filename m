From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] catamaran: use installFonts
Date: Fri, 01 Jan 2027 22:30:14 +0000
Message-ID: <610326.patch.d65031456d4e@nixpkgs.nixlore.dev>
In-Reply-To: <610326@nixpkgs.nixlore.dev>
References: <610326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610326/commits/d65031456d4ef73f95d34ba81fb7e9a69aa06d20
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/catamaran/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ca/catamaran/package.nix b/pkgs/by-name/ca/catamaran/package.nix
index 59cc2e14a925..32c107f7aa7d 100644
--- a/pkgs/by-name/ca/catamaran/package.nix
+++ b/pkgs/by-name/ca/catamaran/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation {
   pname = "catamaran";
@@ -15,14 +16,7 @@ stdenvNoCC.mkDerivation {
 
   stripRoot = false;
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/truetype
-    mv *.ttf $out/share/fonts/truetype/
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://fonts.google.com/specimen/Catamaran";
