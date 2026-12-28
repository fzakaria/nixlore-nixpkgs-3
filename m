From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] _0xpropo: use installFonts
Date: Mon, 28 Dec 2026 22:57:52 +0000
Message-ID: <608702.patch.ae9597576a19@nixpkgs.nixlore.dev>
In-Reply-To: <608702@nixpkgs.nixlore.dev>
References: <608702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608702/commits/ae9597576a194267a791d90a920a4f39955dc07d
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_0/_0xpropo/package.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/_0/_0xpropo/package.nix b/pkgs/by-name/_0/_0xpropo/package.nix
index ba4e24f51aa6..87a6881c6daa 100644
--- a/pkgs/by-name/_0/_0xpropo/package.nix
+++ b/pkgs/by-name/_0/_0xpropo/package.nix
@@ -2,11 +2,17 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "0xpropo";
   version = "1.100";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   src =
     let
       underscoreVersion = builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version;
@@ -16,12 +22,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       hash = "sha256-ZlZNvn9xiOxS+dfGI1rGbh6XlXo3/puAm2vhKh63sK4=";
     };
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 -t $out/share/fonts/opentype/ *.otf
-    install -Dm644 -t $out/share/fonts/truetype/ *.ttf
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Proportional version of the 0xProto font";
