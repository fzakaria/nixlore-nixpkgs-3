From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/21] gst-ffmpeg: Use libav instead of ffmpeg.
Date: Fri, 01 Mar 2013 22:41:56 +0000
Message-ID: <350.patch.335b3f79ecc7@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/335b3f79ecc7b411c97f0e89598f996fd81dac9a
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason is because GStreamer seems to prefer libav, rather than ffmpeg and
doesn't build with ffmpeg at all, so we're switching to libav aswell. But we
don't change the name of gst-ffmpeg into gst-libav yet, as the name wasn't
changed in upstream either.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix b/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
index 1cfa3fcc957b..00f0180ae091 100644
--- a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
@@ -1,6 +1,6 @@
 { fetchgit, stdenv, autoconf, automake, libtool, pkgconfig
 , gst_plugins_base, bzip2, yasm
-, useInternalFfmpeg ? false, ffmpeg ? null }:
+, useInternalLibAV ? false, libav ? null }:
 
 stdenv.mkDerivation rec {
   name = "gst-ffmpeg-${version}";
@@ -17,11 +17,11 @@ stdenv.mkDerivation rec {
   # Upstream strongly recommends against using --with-system-ffmpeg,
   # but we do it anyway because we're so hardcore (and we don't want
   # multiple copies of ffmpeg).
-  configureFlags = stdenv.lib.optionalString (!useInternalFfmpeg) "--with-system-ffmpeg";
+  configureFlags = stdenv.lib.optionalString (!useInternalLibAV) "--with-system-libav";
 
   buildInputs =
     [ autoconf automake libtool pkgconfig bzip2 gst_plugins_base ]
-    ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
+    ++ (if useInternalLibAV then [ yasm ] else [ libav ]);
 
   meta = {
     homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
