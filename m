From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] gst-libav: Switch to the tarball instead of git.
Date: Tue, 07 Aug 2012 10:32:37 +0000
Message-ID: <90.patch.48879e53f4fc@nixpkgs.nixlore.dev>
In-Reply-To: <90@nixpkgs.nixlore.dev>
References: <90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90/commits/48879e53f4fc569f06e1d48ff95464a1beb132bd
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've used git before, as I obviously didn't find the tarballs for gst-ffmpeg
before. And it obviously turned out that newer releases end up in the gst-libav
releases folder, so my bad for being blind.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../libraries/gstreamer/gst-libav/default.nix      | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
index c08cb489b221..13d50c14ad03 100644
--- a/pkgs/development/libraries/gstreamer/gst-libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
@@ -1,4 +1,4 @@
-{ fetchgit, stdenv, autoconf, automake, libtool, pkgconfig
+{ fetchurl, stdenv, autoconf, automake, libtool, pkgconfig
 , gst_plugins_base, bzip2, yasm
 , useInternalLibAV ? false, libav ? null }:
 
@@ -6,10 +6,12 @@ stdenv.mkDerivation rec {
   name = "gst-libav-${version}";
   version = "0.11.92";
 
-  src = fetchgit {
-    url = "git://anongit.freedesktop.org/gstreamer/gst-ffmpeg";
-    rev = "refs/tags/RELEASE-${version}";
-    sha256 = "cd0fb825bfceaea64581272e3db812595a7ee1644281bdc466dc1ecc9c46f8b6";
+  src = fetchurl {
+    urls = [
+      "${meta.homepage}/src/gst-libav/${name}.tar.xz"
+      "mirror://gentoo/distfiles/${name}.tar.xz"
+    ];
+    sha256 = "6376c421e14e3281ec86fcbf3fc62a5296a9705b025dbf0e5841ddf90c8ec2b7";
   };
 
   preConfigure = "autoreconf -vfi";
@@ -24,7 +26,7 @@ stdenv.mkDerivation rec {
     ++ (if useInternalLibAV then [ yasm ] else [ libav ]);
 
   meta = {
-    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
+    homepage = http://gstreamer.freedesktop.org;
     description = "GStreamer's plug-in using LibAV";
     license = "GPLv2+";
   };
