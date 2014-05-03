From: "Wout Mertens" <Wout.Mertens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Use gstreamer 1.0
Date: Sat, 03 May 2014 13:42:52 +0000
Message-ID: <2482.patch.de524f9d18f2@nixpkgs.nixlore.dev>
In-Reply-To: <2482@nixpkgs.nixlore.dev>
References: <2482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2482/commits/de524f9d18f25950a1b2929bec1d2aecaf19c64f
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It still says it can't launch it when running ghb on my Ubuntu box but
at least it's the latest version.
---
 pkgs/applications/video/handbrake/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/video/handbrake/default.nix b/pkgs/applications/video/handbrake/default.nix
index 25775a7fe866..46380a84a7b7 100644
--- a/pkgs/applications/video/handbrake/default.nix
+++ b/pkgs/applications/video/handbrake/default.nix
@@ -22,7 +22,7 @@
   mp4v2, mpeg2dec, x264, libmkv,
   fontconfig, freetype,
   glib, gtk, webkitgtk, intltool, libnotify,
-  gstreamer, gst_plugins_base, dbus_glib, udev,
+  gst_all_1, dbus_glib, udev,
   useGtk ? true,
   useWebKitGtk ? false # This prevents ghb from starting in my tests
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
 
   buildInputsX = stdenv.lib.optionals useGtk [
     glib gtk intltool libnotify
-    gstreamer gst_plugins_base dbus_glib udev
+    gst_all_1.gstreamer gst_all_1.gst-plugins-base dbus_glib udev
   ] ++ stdenv.lib.optionals useWebKitGtk [ webkitgtk ];
 
   # Did not test compiling with it
