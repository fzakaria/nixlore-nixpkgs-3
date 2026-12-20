From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nafees: use installFonts
Date: Sun, 20 Dec 2026 00:45:40 +0000
Message-ID: <604869.patch.4a39e1f0f104@nixpkgs.nixlore.dev>
In-Reply-To: <604869@nixpkgs.nixlore.dev>
References: <604869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604869/commits/4a39e1f0f104cfad22d88dfaee41ef3d05057f23
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nafees/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/na/nafees/package.nix b/pkgs/by-name/na/nafees/package.nix
index edc834d9eb37..bc19383e0a56 100644
--- a/pkgs/by-name/na/nafees/package.nix
+++ b/pkgs/by-name/na/nafees/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  installFonts,
   unzip,
 }:
 
@@ -34,16 +35,13 @@ stdenv.mkDerivation {
     })
   ];
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    installFonts
+    unzip
+  ];
 
   sourceRoot = ".";
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-    # cp $riqa/*.ttf $out/share/fonts/truetype
-  '';
-
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "1wa0j65iz20ij37dazd1rjg8x625m6q1y8g5h7ia48pbc88sr01q";
