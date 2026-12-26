From: "2kybe3" <kybe@kybe.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mupdf: 1.28.5 -> 1.28.7
Date: Sat, 26 Dec 2026 17:07:55 +0000
Message-ID: <607703.patch.807cc8327410@nixpkgs.nixlore.dev>
In-Reply-To: <607703@nixpkgs.nixlore.dev>
References: <607703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607703/commits/807cc8327410043e20eea930f0f6dc73dbb52bad
X-GitHub-Login: kybe236
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/mupdf/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index 3fa91223ddb6..e5888bc8d2b0 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -3,7 +3,6 @@
   lib,
   fetchurl,
   fetchFromGitHub,
-  fetchpatch,
   copyDesktopItems,
   makeDesktopItem,
   desktopToDarwinBundle,
@@ -68,13 +67,13 @@ let
     ]
   );
 in
-stdenv.mkDerivation rec {
-  version = "1.28.5";
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.28.7";
   pname = "mupdf";
 
   src = fetchurl {
-    url = "https://mupdf.com/downloads/archive/${pname}-${version}-source.tar.gz";
-    hash = "sha256-mKXBDNogw5ks33b/ayoRScMr15zHltP3AyMLEYW36TQ=";
+    url = "https://mupdf.com/downloads/archive/${finalAttrs.pname}-${finalAttrs.version}-source.tar.gz";
+    hash = "sha256-QFJSfFBk3BUDP4wthCZlr9QJvlIMn1KUXvcD5d7J0+o=";
   };
 
   patches = [
@@ -184,11 +183,11 @@ stdenv.mkDerivation rec {
 
   desktopItems = lib.optionals (enableGL || enableX11) [
     (makeDesktopItem {
-      name = pname;
-      desktopName = pname;
-      comment = meta.description;
+      name = finalAttrs.pname;
+      desktopName = finalAttrs.pname;
+      comment = finalAttrs.meta.description;
       icon = "mupdf";
-      exec = "${pname} %f";
+      exec = "${finalAttrs.pname} %f";
       terminal = false;
       mimeTypes = [
         "application/epub+zip"
@@ -226,7 +225,7 @@ stdenv.mkDerivation rec {
 
     Name: mupdf
     Description: Library for rendering PDF documents
-    Version: ${version}
+    Version: ${finalAttrs.version}
     Libs: -L\''${libdir} -lmupdf
     Cflags: -I\''${includedir}
     EOF
@@ -293,10 +292,10 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "https://mupdf.com";
     description = "Lightweight PDF, XPS, and E-book viewer and toolkit written in portable C";
-    changelog = "https://cgit.ghostscript.com/cgi-bin/cgit.cgi/mupdf.git/plain/CHANGES?h=refs/tags/${version}";
+    changelog = "https://cgit.ghostscript.com/cgi-bin/cgit.cgi/mupdf.git/plain/CHANGES?h=refs/tags/${finalAttrs.version}";
     license = lib.licenses.agpl3Plus;
     maintainers = with lib.maintainers; [ fpletz ];
     platforms = lib.platforms.unix;
     mainProgram = "mupdf";
   };
-}
+})
