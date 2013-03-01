From: "Jack Cummings" <jack@mudshark.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/21] gst-libav no longer supports using the system ffmpeg.
Date: Fri, 01 Mar 2013 22:42:09 +0000
Message-ID: <350.patch.4990ae1836ea@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/4990ae1836ea03376d523cda7aca9838ff4772c6
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/gstreamer/gst-libav/default.nix     | 15 +++++----------
 1 file changed, 5 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-libav/default.nix b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
index 0e4d0edd8e39..8e16cba22896 100644
--- a/pkgs/development/libraries/gstreamer/gst-libav/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-libav/default.nix
@@ -1,5 +1,4 @@
-{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm
-, useInternalFfmpeg ? false, ffmpeg ? null }:
+{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm }:
 
 stdenv.mkDerivation rec {
   name = "gst-libav-1.0.5";
@@ -12,17 +11,13 @@ stdenv.mkDerivation rec {
     sha256 = "1m9jzga9ahml3dnfm7syz6mglmysqpbkkyr48kka9cwna1kbxy5f";
   };
 
-  # Upstream strongly recommends against using --with-system-ffmpeg,
-  # but we do it anyway because we're so hardcore (and we don't want
-  # multiple copies of ffmpeg).
-  configureFlags = stdenv.lib.optionalString (!useInternalFfmpeg) "--with-system-ffmpeg";
-
   buildInputs =
-    [ pkgconfig bzip2 gst_plugins_base ]
-    ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
+    [ pkgconfig bzip2 gst_plugins_base yasm ];
+
+  enableParallelBuilding = true; 
 
   meta = {
-    homepage = "http://gstreamer.freedesktop.org/releases/gst-ffmpeg";
+    homepage = "http://gstreamer.freedesktop.org/releases/gst-libav";
     description = "GStreamer's plug-in using FFmpeg";
     license = "GPLv2+";
   };
