From: "sempiternal-aurora" <78790545+sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] calibre: 9.17.0 -> 9.19.0
Date: Wed, 09 Dec 2026 06:20:44 +0000
Message-ID: <599705.patch.6005b4f357d4@nixpkgs.nixlore.dev>
In-Reply-To: <599705@nixpkgs.nixlore.dev>
References: <599705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599705/commits/6005b4f357d47209860f04b9e75677ea21b522a9
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add new dependency, refactor to use fetchDebianPatch, explicitly note what the
extra number in the debian tag is, and use python3Packages now that 3.14 is the
default
---
 pkgs/by-name/ca/calibre/package.nix | 41 +++++++++++++++++------------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index 9586d3b82814..a5fc4998d4a0 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   cmake,
   espeak-ng,
-  fetchpatch,
+  fetchDebianPatch,
   ffmpeg,
   fontconfig,
   hunspell,
@@ -28,7 +28,7 @@
   pkg-config,
   podofo,
   poppler-utils,
-  python314Packages,
+  python3Packages,
   qt6,
   speechd-minimal,
   sqlite,
@@ -39,37 +39,37 @@
   speechSupport ? true,
   unrarSupport ? false,
 }:
-let
-  python3Packages = python314Packages; # Calibre 9.0+ requires python3.14+
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "calibre";
-  version = "9.17.0";
+  version = "9.21.0";
 
   __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchurl {
     url = "https://download.calibre-ebook.com/${finalAttrs.version}/calibre-${finalAttrs.version}.tar.xz";
-    hash = "sha256-B1B+qKzl+KD3aME6/beZrWhaY2wc29ixEWLdtBl0O+U=";
+    hash = "sha256-dYpzDLV9yOTz4OCrNC5s2OEQKP22nQwloFGB4WAqzzM=";
   };
 
   patches =
     let
-      debian-source = "ds+_1.1.2-1";
-      debian-tag = "${finalAttrs.version}+${debian-source}";
+      version = "${finalAttrs.version}+ds+~${podofo.version}";
+      debianRevision = "3";
     in
     [
       #  allow for plugin update check, but no calibre version check
-      (fetchpatch {
-        name = "0001-only-plugin-update-${debian-tag}.patch";
-        url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/0001-only-plugin-update.patch";
-        hash = "sha256-2QhNf9CBxvoMiK9ZqBWnA/zdcIYpY+HGG0uguUZbinw=";
+      (fetchDebianPatch {
+        inherit (finalAttrs) pname;
+        inherit version debianRevision;
+        patch = "0001-only-plugin-update.patch";
+        hash = "";
       })
-      (fetchpatch {
-        name = "0007-Hardening-Qt-code-${debian-tag}.patch";
-        url = "https://github.com/debian-calibre/calibre/raw/refs/tags/debian/${debian-tag}/debian/patches/hardening/0007-Hardening-Qt-code.patch";
-        hash = "sha256-IMrk//WCn3rvriBuivnYrurRdLc7R7XBCpaWgHmMcHY=";
+      (fetchDebianPatch {
+        inherit (finalAttrs) pname;
+        inherit version debianRevision;
+        patch = "hardening/0007-Hardening-Qt-code.patch";
+        name = "0007-Hardening-Qt-code.patch";
+        hash = "";
       })
     ];
 
@@ -170,6 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
         jeepney
         pycryptodome
         xxhash
+        kovidgoyal-langtool
         # the following are distributed with calibre, but we use upstream instead
         odfpy
       ]
@@ -207,6 +208,12 @@ stdenv.mkDerivation (finalAttrs: {
     PIPER_TTS_DIR = "${lib.getBin piper-tts}/bin";
   };
 
+  buildPhase = ''
+    runHook preBuild
+    python setup.py build
+    runHook postBuild
+  '';
+
   installPhase = ''
     runHook preInstall
 
