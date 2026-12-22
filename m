From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atkinson-hyperlegible: use installFonts
Date: Tue, 22 Dec 2026 18:48:59 +0000
Message-ID: <606059.patch.a256768f6b8a@nixpkgs.nixlore.dev>
In-Reply-To: <606059@nixpkgs.nixlore.dev>
References: <606059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606059/commits/a256768f6b8a48cab7689c0ac4255ebf6aed866f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkinson-hyperlegible/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/at/atkinson-hyperlegible/package.nix b/pkgs/by-name/at/atkinson-hyperlegible/package.nix
index 021313b35924..eca05836d4da 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible/package.nix
@@ -2,12 +2,18 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "atkinson-hyperlegible";
   version = "0-unstable-2021-04-29";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "atkinson-hyperlegible";
@@ -15,13 +21,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-RN4m5gyY2OiPzRXgFVQ3pq6JdkPcMxV4fRlX2EK+gOM=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 -t $out/share/fonts/opentype fonts/otf/*
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Typeface designed to offer greater legibility and readability for low vision readers";
