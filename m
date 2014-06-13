From: "Jonathan Glines" <auntieNeo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Added a long description. Added the patch file.
Date: Fri, 13 Jun 2014 18:13:25 +0000
Message-ID: <2931.patch.43432b9fcab4@nixpkgs.nixlore.dev>
In-Reply-To: <2931@nixpkgs.nixlore.dev>
References: <2931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2931/commits/43432b9fcab4ed3b8ad3ebeef27b8dad81c2580c
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/X11/nitrogen/default.nix             | 15 ++++++++++++---
 pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch | 10 ++++++++++
 2 files changed, 22 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch

diff --git a/pkgs/tools/X11/nitrogen/default.nix b/pkgs/tools/X11/nitrogen/default.nix
index 5648b5715ecf..beecffd4b06f 100644
--- a/pkgs/tools/X11/nitrogen/default.nix
+++ b/pkgs/tools/X11/nitrogen/default.nix
@@ -1,12 +1,15 @@
 { stdenv, fetchurl, pkgconfig, glib, gtk2, gtkmm }:
 
+let version = "1.5.2";
+in
 stdenv.mkDerivation rec {
-  name = "nitrogen-1.5.2";
+  name = "nitrogen-${version}";
 
   src = fetchurl {
-    url = "http://projects.l3ib.org/nitrogen/files/nitrogen-1.5.2.tar.gz";
+    url = "http://projects.l3ib.org/nitrogen/files/nitrogen-${version}.tar.gz";
     sha256 = "60a2437ce6a6c0ba44505fc8066c1973140d4bb48e1e5649f525c7b0b8bf9fd2";
   };
+
   buildInputs = [ glib gtk2 gtkmm pkgconfig ];
 
   NIX_LDFLAGS = "-lX11";
@@ -14,7 +17,13 @@ stdenv.mkDerivation rec {
   patches = [ ./nitrogen-env-bash.patch ];
 
   meta = {
-    description = "A background browser and setter for X windows";
+    description = "A wallpaper browser and setter for X11";
+    longDescription = ''
+      nitrogen is a lightweight utility that can set the root background on X11.
+      It operates independently of any desktop environment, and supports
+      multi-head with Xinerama. Wallpapers are browsable with a convenient GUI,
+      and settings are stored in a human-readable config file.
+    '';
     homepage = http://projects.l3ib.org/nitrogen/;
     license = stdenv.lib.licenses.gpl2;
     platforms = stdenv.lib.platforms.linux;
diff --git a/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch b/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch
new file mode 100644
index 000000000000..dd8574dcd628
--- /dev/null
+++ b/pkgs/tools/X11/nitrogen/nitrogen-env-bash.patch
@@ -0,0 +1,10 @@
+diff --git a/data/icon-theme-installer b/data/icon-theme-installer
+index 328cf73..ca5d226 100755
+--- a/data/icon-theme-installer
++++ b/data/icon-theme-installer
+@@ -1,4 +1,4 @@
+-#!/bin/bash
++#!/usr/bin/env bash
+ 
+ # icon-theme-installer
+ # Copyright (C) 2006 Novell, Inc.
