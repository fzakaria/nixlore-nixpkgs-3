From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/21] gstreamer: Update all modules to version 0.11.93.
Date: Fri, 01 Mar 2013 22:42:04 +0000
Message-ID: <350.patch.b934d68c5ff0@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/b934d68c5ff0fe0d2239e27048947173cf7839fe
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except gnonlin, which unfortunately isn't available for the upcoming release
yet.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/gst-libav/default.nix    | 4 ++--
 .../libraries/gstreamer/gst-plugins-bad/default.nix           | 4 ++--
 .../libraries/gstreamer/gst-plugins-base/default.nix          | 4 ++--
 .../libraries/gstreamer/gst-plugins-good/default.nix          | 4 ++--
 .../libraries/gstreamer/gst-plugins-ugly/default.nix          | 4 ++--
 pkgs/development/libraries/gstreamer/gstreamer/default.nix    | 4 ++--
 6 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
index 13d50c14ad03..5e7fc2fe8147 100644
--- a/pkgs/development/libraries/gstreamer/gst-libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
@@ -4,14 +4,14 @@
 
 stdenv.mkDerivation rec {
   name = "gst-libav-${version}";
-  version = "0.11.92";
+  version = "0.11.93";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-libav/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
     ];
-    sha256 = "6376c421e14e3281ec86fcbf3fc62a5296a9705b025dbf0e5841ddf90c8ec2b7";
+    sha256 = "d991612a12230c0efdbe54e97597acb554524c056bb0b2c7fd3838a88d9e5cf2";
   };
 
   preConfigure = "autoreconf -vfi";
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
index bb1bfab282e3..31f33358a0ae 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-bad/default.nix
@@ -2,14 +2,14 @@
 , libdvdnav, libdvdread }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-bad-0.11.92";
+  name = "gst-plugins-bad-0.11.93";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-bad/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "deb68624cd27dcdeea49ff6ed149ae6a3c755ec8d386e541faa073276f0c9402";
+    sha256 = "b233098ce9e7b5f3e123ca60faedd0794aee2ed00d87a04884646bdb2195d7a6";
   };
 
   buildInputs =
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
index f4ac209066a7..1621865b9270 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-base/default.nix
@@ -8,14 +8,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-base-0.11.92";
+  name = "gst-plugins-base-0.11.93";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-base/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "00ad53f405a57b8c812edfbb0978be6bf57d0c8ea91069e8024c4d1aacf60902";
+    sha256 = "d0cce74557a7815c0a9dae7ae9241eea6314478e0bfa3759dbac1b63bcff51d8";
   };
 
   patchPhase = ''
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
index f7ec837d3a38..8b6281878e66 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-good/default.nix
@@ -5,14 +5,14 @@
 }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-good-0.11.92";
+  name = "gst-plugins-good-0.11.93";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-good/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "b269ac044108d4325ab5009ab23c615141f00c5acce0202b79672bab2b74b553";
+    sha256 = "6ef9b537284f0cd9e727d31f36eef907333d16e7deb6d61a93df738f00c5c93c";
   };
 
   configureFlags = "--disable-oss";
diff --git a/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
index 000fc2fa895a..a852d73453c4 100644
--- a/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-plugins-ugly/default.nix
@@ -2,14 +2,14 @@
 , libmad, libdvdread, libmpeg2, libcdio, a52dec }:
 
 stdenv.mkDerivation rec {
-  name = "gst-plugins-ugly-0.11.92";
+  name = "gst-plugins-ugly-0.11.93";
 
   src = fetchurl {
     urls = [
       "${meta.homepage}/src/gst-plugins-ugly/${name}.tar.xz"
       "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "51d4ebd7728787722d649984cfa4633baf84412a05962cf82fc2b20a2f944d88";
+    sha256 = "d6654430c65e620fc9bd3d471bca43993eb698fe0a0b23bab76f4fd46cccbb30";
   };
 
   buildInputs =
diff --git a/pkgs/development/libraries/gstreamer/gstreamer/default.nix b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
index 460092bf98fd..62729778376e 100644
--- a/pkgs/development/libraries/gstreamer/gstreamer/default.nix
+++ b/pkgs/development/libraries/gstreamer/gstreamer/default.nix
@@ -1,14 +1,14 @@
 { fetchurl, stdenv, perl, python, bison, flex, pkgconfig, glib, libxml2 }:
 
 stdenv.mkDerivation rec {
-  name = "gstreamer-0.11.92";
+  name = "gstreamer-0.11.93";
 
   src = fetchurl {
     urls =
       [ "${meta.homepage}/src/gstreamer/${name}.tar.xz"
         "mirror://gentoo/distfiles/${name}.tar.xz"
       ];
-    sha256 = "5e41428eea3f62711bede6fd9457ac836874215fcfe5d6775c3f2000452da281";
+    sha256 = "aa925faddbfbc9d8f8d1289d781736e6aa116c75ba7a48ca1b3d78d397c1095a";
   };
 
   buildInputs = [ perl python bison flex pkgconfig ];
