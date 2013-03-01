From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/21] gst-ffmpeg: Update to version 0.11.92.
Date: Fri, 01 Mar 2013 22:41:55 +0000
Message-ID: <350.patch.6c64b01b69b3@nixpkgs.nixlore.dev>
In-Reply-To: <350@nixpkgs.nixlore.dev>
References: <350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350/commits/6c64b01b69b33dfd36db298842bf8b7cfbcf6636
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version is only available in Git so far, so we just fetchgit the
corresponding tag. Unfortunately deepClone can't be set to false in fetchgit, so
we might want to fix this someday to avoid fetching a bunch of dependencies we
don't need either if useInternalFfmpeg is true.

Of course we also need to run autoreconf, because the Git source tree doesn't
contain a generated configure script already.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 .../gstreamer/gst-ffmpeg/default.nix          | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix b/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
index e7aaaa46a96a..1cfa3fcc957b 100644
--- a/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
+++ b/pkgs/development/libraries/gstreamer/gst-ffmpeg/default.nix
@@ -1,24 +1,26 @@
-{ fetchurl, stdenv, pkgconfig, gst_plugins_base, bzip2, yasm
+{ fetchgit, stdenv, autoconf, automake, libtool, pkgconfig
+, gst_plugins_base, bzip2, yasm
 , useInternalFfmpeg ? false, ffmpeg ? null }:
 
 stdenv.mkDerivation rec {
-  name = "gst-ffmpeg-0.10.12";
+  name = "gst-ffmpeg-${version}";
+  version = "0.11.92";
 
-  src = fetchurl {
-    urls = [
-      "http://gstreamer.freedesktop.org/src/gst-ffmpeg/${name}.tar.bz2"
-      "mirror://gentoo/distfiles/${name}.tar.bz2"
-      ];
-    sha256 = "0fyppl8q18g71jd2r0mbiqk8hhrdxq43dglma06mxyjb5c80fxxi";
+  src = fetchgit {
+    url = "git://anongit.freedesktop.org/gstreamer/gst-ffmpeg";
+    rev = "refs/tags/RELEASE-${version}";
+    sha256 = "cd0fb825bfceaea64581272e3db812595a7ee1644281bdc466dc1ecc9c46f8b6";
   };
 
+  preConfigure = "autoreconf -vfi";
+
   # Upstream strongly recommends against using --with-system-ffmpeg,
   # but we do it anyway because we're so hardcore (and we don't want
   # multiple copies of ffmpeg).
   configureFlags = stdenv.lib.optionalString (!useInternalFfmpeg) "--with-system-ffmpeg";
 
   buildInputs =
-    [ pkgconfig bzip2 gst_plugins_base ]
+    [ autoconf automake libtool pkgconfig bzip2 gst_plugins_base ]
     ++ (if useInternalFfmpeg then [ yasm ] else [ ffmpeg ]);
 
   meta = {
