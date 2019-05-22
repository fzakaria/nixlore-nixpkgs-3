From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plata-theme: 0.7.6 -> 0.8.1
Date: Wed, 22 May 2019 13:53:03 +0000
Message-ID: <61884.patch.04b7ef8fed15@nixpkgs.nixlore.dev>
In-Reply-To: <61884@nixpkgs.nixlore.dev>
References: <61884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61884/commits/04b7ef8fed150a1fcbc7acfff2d5578d3bca9365
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update to version 0.8.1
- Use pname instead of of name
- Dropped Mate desktop support (since 0.7.0)
- Requires zip as build dependency for telegram (since 0.7.7)
---
 pkgs/data/themes/plata/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/data/themes/plata/default.nix b/pkgs/data/themes/plata/default.nix
index b43a6e35ab25..8fc2a632e6e2 100644
--- a/pkgs/data/themes/plata/default.nix
+++ b/pkgs/data/themes/plata/default.nix
@@ -1,9 +1,8 @@
-{ stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, parallel
+{ stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, parallel, zip
 , sassc, inkscape, libxml2, gnome2, gdk_pixbuf, librsvg, gtk-engine-murrine
 , cinnamonSupport ? true
 , gnomeFlashbackSupport ? true
 , gnomeShellSupport ? true
-, mateSupport ? true
 , openboxSupport ? true
 , xfceSupport ? true
 , gtkNextSupport ? false
@@ -17,14 +16,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "plata-theme-${version}";
-  version = "0.7.6";
+  pname = "plata-theme";
+  version = "0.8.1";
 
   src = fetchFromGitLab {
     owner = "tista500";
     repo = "plata-theme";
     rev = version;
-    sha256 = "1jllsl2h3zdvlp3k2dy3h4jyccrzzymwbqz43jhnm6mxxabxzijg";
+    sha256 = "0nq1c12ldaz9750dcb1vz0ff10s4171pjsd21sih1sz89z64q2hy";
   };
 
   preferLocalBuild = true;
@@ -37,7 +36,8 @@ stdenv.mkDerivation rec {
     inkscape
     libxml2
     gnome2.glib.dev
-  ];
+  ]
+  ++ (stdenv.lib.optional (telegramSupport != null) zip);
 
   buildInputs = [
     gdk_pixbuf
@@ -57,7 +57,6 @@ stdenv.mkDerivation rec {
       (enableFeature cinnamonSupport "cinnamon")
       (enableFeature gnomeFlashbackSupport "flashback")
       (enableFeature gnomeShellSupport "gnome")
-      (enableFeature mateSupport "mate")
       (enableFeature openboxSupport "openbox")
       (enableFeature xfceSupport "xfce")
       (enableFeature gtkNextSupport "gtk_next")
