From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] curie: use installFonts
Date: Tue, 22 Dec 2026 18:53:12 +0000
Message-ID: <606062.patch.2cb38727d13f@nixpkgs.nixlore.dev>
In-Reply-To: <606062@nixpkgs.nixlore.dev>
References: <606062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606062/commits/2cb38727d13ff9f5df493176cfe1ae7c3f96faf1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/curie/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cu/curie/package.nix b/pkgs/by-name/cu/curie/package.nix
index e14f6b0d051f..94242cd48555 100644
--- a/pkgs/by-name/cu/curie/package.nix
+++ b/pkgs/by-name/cu/curie/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,14 +16,7 @@ stdenvNoCC.mkDerivation rec {
 
   sourceRoot = ".";
 
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/share/fonts/misc
-    install *.otb $out/share/fonts/misc
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Upscaled version of scientifica";
