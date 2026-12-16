From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vdrsymbols: use installFonts
Date: Wed, 16 Dec 2026 23:16:10 +0000
Message-ID: <603447.patch.8c9e4362787b@nixpkgs.nixlore.dev>
In-Reply-To: <603447@nixpkgs.nixlore.dev>
References: <603447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603447/commits/8c9e4362787bdd837a27d55ad926ec2bb7dbfec8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdrsymbols/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/vd/vdrsymbols/package.nix b/pkgs/by-name/vd/vdrsymbols/package.nix
index 6bfbc1f51f5a..cdbb61d7e37d 100644
--- a/pkgs/by-name/vd/vdrsymbols/package.nix
+++ b/pkgs/by-name/vd/vdrsymbols/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,13 +14,7 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-YxB+JcDkta5are+OQyP/WKDL0vllgn0m26bU9mQ3C/Q=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t "$out/share/fonts/truetype" *.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "DejaVu fonts with additional symbols used by VDR";
