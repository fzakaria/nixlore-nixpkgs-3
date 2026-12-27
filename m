From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] migmix: use installFonts
Date: Sun, 27 Dec 2026 22:43:42 +0000
Message-ID: <608255.patch.d620d0177ad2@nixpkgs.nixlore.dev>
In-Reply-To: <608255@nixpkgs.nixlore.dev>
References: <608255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608255/commits/d620d0177ad2c26f8fa2680c322c15ee79831577
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/migmix/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/migmix/package.nix b/pkgs/by-name/mi/migmix/package.nix
index 5c30e7892b07..46c03b39552f 100644
--- a/pkgs/by-name/mi/migmix/package.nix
+++ b/pkgs/by-name/mi/migmix/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchzip,
+  installFonts,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -29,9 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontUnpack = true;
 
-  installPhase = ''
-    find $srcs -name '*.ttf' -exec install -m644 -Dt $out/share/fonts/truetype/migmix {} \;
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
