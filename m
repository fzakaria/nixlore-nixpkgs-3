From: "Daniel Jour" <Daniel.Oertwig@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] x3270: init at 3.4ga9
Date: Sun, 15 Nov 2015 08:29:34 +0000
Message-ID: <11031.patch.b0ac3a6a821e@nixpkgs.nixlore.dev>
In-Reply-To: <11031@nixpkgs.nixlore.dev>
References: <11031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11031/commits/b0ac3a6a821e23724990552730d08333db85a6fe
X-GitHub-Login: musteresel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x3270 is an IBM 3270 terminal emulator for the X Window System. It comes
with some other - related - tools, such as a ncurses version or a
version intended for use with scripts. These tools are currently
unconditionally built, this is a possible point of improvement. Also the
man pages unfortunately don't install with this nix expression.

Version 3.4ga9 is the current (23. Oct 2015) stable version of this
software.
---
 pkgs/applications/misc/x3270/default.nix      | 27 +++++++++++++++++++
 .../misc/x3270/repair-interpreter.patch       | 22 +++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 3 files changed, 51 insertions(+)
 create mode 100644 pkgs/applications/misc/x3270/default.nix
 create mode 100644 pkgs/applications/misc/x3270/repair-interpreter.patch

diff --git a/pkgs/applications/misc/x3270/default.nix b/pkgs/applications/misc/x3270/default.nix
new file mode 100644
index 000000000000..f1ce6dc64788
--- /dev/null
+++ b/pkgs/applications/misc/x3270/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, autoconf, x11, bdftopcf, mkfontdir, ncurses, tcl,
+  libXaw }:
+
+stdenv.mkDerivation {
+  name = "x3270-3.4ga9";
+  src = fetchgit {
+    url = git://git.code.sf.net/p/x3270/code;
+    rev = "refs/tags/3.4ga9";
+    sha256 = "a9e0cf49862d9746e7a273e00a66bbd053cf38c3ed816d6ace19af597576743f";
+  };
+
+  patches = [ ./repair-interpreter.patch ];
+  
+  meta = {
+    homepage = http://x3270.bgp.nu/index.html;
+    description = "x3270 is an IBM 3270 terminal emulator for the X Window System.";
+    platforms = stdenv.lib.platforms.all;
+  };
+
+  buildInputs = [ autoconf x11 bdftopcf mkfontdir ncurses tcl libXaw];
+  
+  preConfigure = "make -f Makefile.aux prepare";
+  configureFlags = "--enable-unix"; # TODO only build part of the tools
+  preBuild = "make depend";
+  installTargets = "install"; # TODO install.man target fails
+}
+
diff --git a/pkgs/applications/misc/x3270/repair-interpreter.patch b/pkgs/applications/misc/x3270/repair-interpreter.patch
new file mode 100644
index 000000000000..fbc06f64aa14
--- /dev/null
+++ b/pkgs/applications/misc/x3270/repair-interpreter.patch
@@ -0,0 +1,22 @@
+From 5c89e4ad7ae080aea69e98c45233b3b2b7627d98 Mon Sep 17 00:00:00 2001
+From: Daniel Jour <Daniel.Oertwig@gmail.com>
+Date: Sat, 14 Nov 2015 19:55:46 +0100
+Subject: [PATCH] Repaired defect interpreter of m4man
+
+---
+ Common/m4man | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Common/m4man b/Common/m4man
+index 4b4e6dd..070d256 100755
+--- a/Common/m4man
++++ b/Common/m4man
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!/usr/bin/env bash
+ # generate a man page or html man page from m4 source
+ function usage()
+ {
+-- 
+2.5.2
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9eb1d515d934..7e3a7d879f61 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13559,6 +13559,8 @@ let
 
   xterm = callPackage ../applications/misc/xterm { };
 
+  x3270 = callPackage ../applications/misc/x3270 { };
+
   finalterm = callPackage ../applications/misc/finalterm { };
 
   roxterm = callPackage ../applications/misc/roxterm {
