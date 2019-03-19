From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to build Octave with (QT5) GUI?
Date: Tue, 19 Mar 2019 11:18:25 +0000
Message-ID: <57900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57900
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm trying to build octave with QT5 and with GUI (of course, when I try to build it with GUI, right?).

Unfortunately, after the build:
```
$ ./result/bin/octave-5.1.0 --gui
octave: GUI features missing or disabled in this build
$ ./result/bin/octave-5.1.0 --force-gui
octave: GUI features missing or disabled in this build
```
### Steps to reproduce

Apply this patch:
```
From cb35c8db9f4ea73044bb691c89543e0cd33ae6b4 Mon Sep 17 00:00:00 2001
From: m <m@d>
Date: Tue, 19 Mar 2019 05:59:40 -0400
Subject: [PATCH] WIP: Try to use QT5

---
 pkgs/development/interpreters/octave/default.nix | 13 +++++++++++--
 pkgs/top-level/all-packages.nix                  | 15 +++++++++------
 2 files changed, 20 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/interpreters/octave/default.nix b/pkgs/development/interpreters/octave/default.nix
index d3dda76..f777acc 100644
--- a/pkgs/development/interpreters/octave/default.nix
+++ b/pkgs/development/interpreters/octave/default.nix
@@ -1,8 +1,12 @@
 { stdenv, fetchurl, gfortran, readline, ncurses, perl, flex, texinfo, qhull
 , libsndfile, portaudio, libX11, graphicsmagick, pcre, pkgconfig, libGLU_combined, fltk
 , fftw, fftwSinglePrec, zlib, curl, qrupdate, openblas, arpack, libwebp
-, qt ? null, qscintilla ? null, ghostscript ? null, llvm ? null, hdf5 ? null,glpk ? null
+, qscintilla ? null, ghostscript ? null, llvm ? null, hdf5 ? null,glpk ? null
 , suitesparse ? null, gnuplot ? null, jdk ? null, python ? null, overridePlatforms ? null
+, qtbase
+, qtsvg
+, qttools
+, qtscript
 }:
 
 let
@@ -20,6 +24,7 @@ in
 stdenv.mkDerivation rec {
   version = "5.1.0";
   name = "octave-${version}";
+
   src = fetchurl {
     url = "mirror://gnu/octave/${name}.tar.gz";
     sha256 = "15blrldzwyxma16rnd4n01gnsrriii0dwmyca6m7qz62r8j12sz3";
@@ -28,7 +33,9 @@ stdenv.mkDerivation rec {
   buildInputs = [ gfortran readline ncurses perl flex texinfo qhull
     graphicsmagick pcre pkgconfig fltk zlib curl openblas libsndfile fftw
     fftwSinglePrec portaudio qrupdate arpack libwebp ]
-    ++ (stdenv.lib.optional (qt != null) qt)
+    ++ (stdenv.lib.optional (qtbase != null) 
+        [ qtbase qtsvg qtscript ]
+       )
     ++ (stdenv.lib.optional (qscintilla != null) qscintilla)
     ++ (stdenv.lib.optional (ghostscript != null) ghostscript)
     ++ (stdenv.lib.optional (llvm != null) llvm)
@@ -41,6 +48,8 @@ stdenv.mkDerivation rec {
     ++ (stdenv.lib.optionals (!stdenv.isDarwin) [ libGLU_combined libX11 ])
     ;
 
+  nativeBuildInputs = [ qttools ];
+
   # makeinfo is required by Octave at runtime to display help
   prePatch = ''
     substituteInPlace libinterp/corefcn/help.cc \
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d95ef37..b0365c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7960,7 +7960,10 @@ in
   inherit (
     let
       defaultOctaveOptions = {
-        qt = null;
+        qtbase   = null;
+        qtsvg    = null;
+        qttools  = null;
+        qtscript = null;
         ghostscript = null;
         graphicsmagick = null;
         llvm = null;
@@ -7979,12 +7982,12 @@ in
       octave = callPackage ../development/interpreters/octave defaultOctaveOptions;
       octaveHg = lowPrio (callPackage ../development/interpreters/octave/hg.nix hgOctaveOptions);
   }) octave octaveHg;
-
-  octaveFull = (lowPrio (octave.override {
-    qt = qt4;
-    overridePlatforms = ["x86_64-linux" "x86_64-darwin"];
+  
+  octaveFull = libsForQt5.callPackage ../development/interpreters/octave {
     openblas = if stdenv.isDarwin then openblasCompat else openblas;
-  }));
+    overridePlatforms = ["x86_64-linux" "x86_64-darwin"];
+    suitesparse = null;
+  };
 
   ocropus = callPackage ../applications/misc/ocropus { };
 
-- 
1.8.3.1

```
and then
```
$ nix-build -A octaveFull
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 3.10.0-957.el7.x86_64, CentOS Linux, 7 (Core)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.1`
 - channels(m): `"nixpkgs-19.09pre172984.0125544e2a0"`
 - nixpkgs: `/home/m/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57900
