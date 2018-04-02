From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacspeak: init at 47
Date: Mon, 02 Apr 2018 16:35:56 +0000
Message-ID: <38343.patch.8548ca2e906a@nixpkgs.nixlore.dev>
In-Reply-To: <38343@nixpkgs.nixlore.dev>
References: <38343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38343/commits/8548ca2e906ae71206847117de4c5f5fd61033bc
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs-modes/emacspeak/default.nix | 30 +++++++++++--------
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
index 53ed2d2eb09d..877dd3abdb59 100644
--- a/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
+++ b/pkgs/applications/editors/emacs-modes/emacspeak/default.nix
@@ -1,36 +1,40 @@
 { stdenv, fetchurl, makeWrapper, emacs, texinfo, tcl, tk, tclx
-, espeakTTS ? true, espeak ? null
+, espeakTTS ? true, espeak-classic ? null
 , outLoudTTS ? false, glibc_multi ? null, alsaLib ? null
 , decTalkTTS ? false}:
 
-assert espeakTTS -> espeak != null;
+assert espeakTTS -> espeak-classic != null;
 
 assert outLoudTTS -> glibc_multi != null;
 assert outLoudTTS -> alsaLib != null;
 assert outLoudTTS -> false; # Could not get it to work
-
 assert decTalkTTS -> false; # Could not get it to work
 
 stdenv.mkDerivation rec {
   name = "emacspeak-${version}";
-  version = "44.0";
+  version = "47.0";
 
   src = fetchurl {
-    url = "https://github.com/tvraman/emacspeak/releases/download/44.0/${name}.tar.bz2";
-    sha256 = "1mbgfcd2hk8xya85cx7zwd4k5zn2lqqqqmqpc35860ljsm58zspq";
+    url = "https://github.com/tvraman/emacspeak/releases/download/${version}/${name}.tar.bz2";
+    sha256 = "0xbcc266x752y68s3g096m161irzvsqym3axzqn8rb276a8x55n7";
   };
 
   tclLibraries = [ tclx tk ];
   tclLibPaths = stdenv.lib.concatStringsSep " "
     (map (p: "${p}/lib/${p.libPrefix}") tclLibraries);
 
-  buildInputs = [ makeWrapper emacs texinfo
-                  espeak glibc_multi alsaLib
-                  tcl ] ++ tclLibraries;
+  buildInputs = [ 
+    makeWrapper
+    emacs
+    texinfo
+    espeak-classic
+    glibc_multi
+    alsaLib
+    tcl
+  ] ++ tclLibraries;
 
   configurePhase = ''
     make config
-
     ${if espeakTTS then "" else
       "sed '/INSTALL.*ESPEAK/d' -i Makefile"}
     ${if outLoudTTS then "" else
@@ -41,7 +45,6 @@ stdenv.mkDerivation rec {
 
   buildPhase = ''
     make
-
     ${if espeakTTS then
       "(cd servers/linux-espeak;
         make)"
@@ -57,7 +60,8 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    make prefix=$out SRC=$out/share/emacs/site-lisp/emacspeak install
+    mkdir $out
+    cp -R * $out
 
     ${if espeakTTS then
       "(cd servers/linux-espeak;
@@ -73,7 +77,7 @@ stdenv.mkDerivation rec {
     else ""}
 
     for prog in `grep -rl '^#!/usr/bin/tclsh' $out`; do
-      wrapProgram "$prog" --set TCLLIBPATH '"${tclLibPaths}"'
+      wrapProgram "$prog" --set TCLLIBPATH "${tclLibPaths}"
     done
   '';
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 07e35a05180d..c16c3359d6d0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15250,6 +15250,8 @@ with pkgs;
   emacsPackagesNg = emacs25PackagesNg;
   emacsMelpa = emacs25PackagesNg; # for backward compatibility
 
+  emacspeak = callPackage ../applications/editors/emacs-modes/emacspeak { };
+
   emacs25 = callPackage ../applications/editors/emacs {
     # use override to enable additional features
     libXaw = xorg.libXaw;
