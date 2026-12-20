From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] meslo-lg: use insallFonts
Date: Sun, 20 Dec 2026 00:59:09 +0000
Message-ID: <604877.patch.61dc59d4234f@nixpkgs.nixlore.dev>
In-Reply-To: <604877@nixpkgs.nixlore.dev>
References: <604877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604877/commits/61dc59d4234fac047537c3098047985c63c0d3e4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meslo-lg/package.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/me/meslo-lg/package.nix b/pkgs/by-name/me/meslo-lg/package.nix
index 3a2689b8dcbe..0ab363eaf946 100644
--- a/pkgs/by-name/me/meslo-lg/package.nix
+++ b/pkgs/by-name/me/meslo-lg/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  installFonts,
   unzip,
 }:
 let
@@ -21,7 +22,10 @@ in
 stdenv.mkDerivation {
   inherit pname version;
 
-  nativeBuildInputs = [ unzip ];
+  nativeBuildInputs = [
+    installFonts
+    unzip
+  ];
 
   sourceRoot = ".";
 
@@ -30,11 +34,6 @@ stdenv.mkDerivation {
     unzip -j ${meslo-lg-dz}
   '';
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp *.ttf $out/share/fonts/truetype
-  '';
-
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
   outputHash = "1cppf8sk6r5wjnnas9n6iyag6pj9jvaic66lvwpqg3742s5akx6x";
