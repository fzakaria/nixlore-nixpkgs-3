From: "Yuriy Taraday" <yorik.sar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qtbase: use glibc_bash
Date: Thu, 15 Mar 2018 09:02:41 +0000
Message-ID: <37082.patch.0a2a42f4ac1f@nixpkgs.nixlore.dev>
In-Reply-To: <37082@nixpkgs.nixlore.dev>
References: <37082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37082/commits/0a2a42f4ac1f10f79c94b687ec5b2dbd313f3e47
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least qmake relies on popen using shell not as simple as our /bin/sh,
so use bash for it.
---
 pkgs/development/libraries/qt-5/5.10/default.nix |  2 ++
 pkgs/top-level/all-packages.nix                  | 13 +++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/5.10/default.nix b/pkgs/development/libraries/qt-5/5.10/default.nix
index 2ff9a46bc772..dc81aae0aa1a 100644
--- a/pkgs/development/libraries/qt-5/5.10/default.nix
+++ b/pkgs/development/libraries/qt-5/5.10/default.nix
@@ -18,6 +18,7 @@ top-level attribute to `top-level/all-packages.nix`.
 {
   newScope,
   stdenv, fetchurl, makeSetupHook, makeWrapper,
+  qtbaseStdenv,
   bison, cups ? null, harfbuzz, libGL, perl,
   gstreamer, gst-plugins-base, gtk3, dconf,
 
@@ -65,6 +66,7 @@ let
 
       qtbase = callPackage ../modules/qtbase.nix {
         inherit (srcs.qtbase) src version;
+        stdenv = qtbaseStdenv;
         patches = patches.qtbase;
         inherit bison cups harfbuzz libGL;
         withGtk3 = true; inherit dconf gtk3;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5a77a3aa0267..6dc607580366 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38,6 +38,18 @@ with pkgs;
 
   stdenvNoCC = stdenv.override { cc = null; };
 
+  stdenvBashGlibc = stdenv.override {
+    allowedRequisites = null;
+    cc = wrapCCWith {
+      cc = stdenv.cc.cc;
+      libc = glibc_bash;
+      bintools = wrapBintoolsWith {
+        bintools = binutils-unwrapped;
+        libc = glibc_bash;
+      };
+    };
+  };
+
   # For convenience, allow callers to get the path to Nixpkgs.
   path = ../..;
 
@@ -11032,6 +11044,7 @@ with pkgs;
     (import ../development/libraries/qt-5/5.10) {
       inherit newScope;
       inherit stdenv fetchurl makeSetupHook makeWrapper;
+      qtbaseStdenv = if stdenv.cc.libc == glibc then stdenvBashGlibc else stdenv;
       bison = bison2; # error: too few arguments to function 'int yylex(...
       inherit cups;
       harfbuzz = harfbuzz-icu;
