From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mno16: use installFonts, finalAttrs
Date: Tue, 29 Dec 2026 22:58:28 +0000
Message-ID: <609190.patch.871ca5f3e5ca@nixpkgs.nixlore.dev>
In-Reply-To: <609190@nixpkgs.nixlore.dev>
References: <609190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609190/commits/871ca5f3e5cac250c66e05fe4aa53cbb41105519
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mn/mno16/package.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/mn/mno16/package.nix b/pkgs/by-name/mn/mno16/package.nix
index 446965007c86..7f68ef817924 100644
--- a/pkgs/by-name/mn/mno16/package.nix
+++ b/pkgs/by-name/mn/mno16/package.nix
@@ -1,27 +1,30 @@
 {
+  installFonts,
   lib,
   stdenvNoCC,
   fetchzip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mno16";
   version = "1.0";
 
   src = fetchzip {
-    url = "https://github.com/sevmeyer/mno16/releases/download/${version}/mno16-${version}.zip";
+    url = "https://github.com/sevmeyer/mno16/releases/download/${finalAttrs.version}/mno16-${finalAttrs.version}.zip";
     stripRoot = false;
     hash = "sha256-xJQ9V7GlGUTEeYhqYFl/SemS6iqV0eW85YOn/tLgA+M=";
   };
 
-  installPhase = ''
-    mkdir -p $out/share/fonts/truetype
-    cp fonts/*.ttf $out/share/fonts/truetype/
-  '';
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Minimalist monospaced font";
     homepage = "https://sev.dev/fonts/mno16";
     license = lib.licenses.cc0;
   };
-}
+})
