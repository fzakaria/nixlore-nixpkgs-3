From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] scantpaper: add missing runtime dependencies
Date: Sun, 15 Nov 2026 04:45:19 +0000
Message-ID: <588469.patch.ba6d40c03f12@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/ba6d40c03f124434cd9920187a8b2a8986110c5a
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ghostscript_headless: Optional pdf2ps backend for PostScript output
- imagemagick: Save image and Save as PDF both require imagemagick
- jbig2enc: JBIG2 PDF compression requires jbig2
- poppler-utils: PDF import, prepend and append, and optional backend for PostScript output
- xdg-utils: Email as PDF requires xdg-email

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/sc/scantpaper/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index f8098ee3d846..41b338a2a7a3 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -10,6 +10,11 @@
   djvulibre,
   libtiff,
   qpdf,
+  imagemagick,
+  jbig2enc,
+  poppler-utils,
+  ghostscript_headless,
+  xdg-utils,
 
   # tests
   appstream,
@@ -17,8 +22,6 @@
   writableTmpDirAsHomeHook,
   xvfb,
   imagemagickBig,
-  poppler-utils,
-  ghostscript,
   tesseract,
 }:
 
@@ -29,6 +32,11 @@ let
     djvulibre
     libtiff
     qpdf
+    ghostscript_headless
+    imagemagick
+    jbig2enc
+    poppler-utils
+    xdg-utils
   ];
 
 in
@@ -98,8 +106,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ++ [
       xvfb
       imagemagickBig # "big" version needed for text rendering in tests
-      poppler-utils
-      ghostscript
       appstream # Provides `appstreamcli` used by `test_appstream_validate`.
     ]
     ++ runtimeExecDeps;
