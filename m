From: "Ryan Orendorff" <orendorff@magneticinsight.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vlc: fix GLib-GIO-ERROR rg.gtk.Settings.FileChooser
Date: Wed, 18 Dec 2019 02:41:54 +0000
Message-ID: <75851.patch.a88f17c99f50@nixpkgs.nixlore.dev>
In-Reply-To: <75851@nixpkgs.nixlore.dev>
References: <75851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75851/commits/a88f17c99f509edf4bbe329bf457d2ed6ad5d3d3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On gnome 3.34, attempting to open a file from the VLC media menu causes the
following error.

    (vlc:22800): GLib-GIO-ERROR **: 10:08:13.004: Settings schema
    'org.gtk.Settings.FileChooser' does not contain a key named
    'show-type-column' Trace/breakpoint trap (core dumped)

Adding the wrapQtAppsHook allows gnome access to this schema setting.
---
 pkgs/applications/video/vlc/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/video/vlc/default.nix b/pkgs/applications/video/vlc/default.nix
index 2396a224d451..7b74c7fb9397 100644
--- a/pkgs/applications/video/vlc/default.nix
+++ b/pkgs/applications/video/vlc/default.nix
@@ -9,7 +9,8 @@
 , libass, libva, libdvbpsi, libdc1394, libraw1394, libopus
 , libvdpau, libsamplerate, live555, fluidsynth, wayland, wayland-protocols
 , onlyLibVLC ? false
-, withQt5 ? true, qtbase ? null, qtsvg ? null, qtx11extras ? null, wrapQtAppsHook ? null
+, withQt5 ? true, qtbase ? null, qtsvg ? null, qtx11extras ? null
+, wrapQtAppsHook ? null, wrapGAppsHook ? null
 , jackSupport ? false
 , removeReferencesTo
 , chromecastSupport ? true, protobuf, libmicrodns
@@ -21,7 +22,7 @@
 
 with stdenv.lib;
 
-assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null);
+assert (withQt5 -> qtbase != null && qtsvg != null && qtx11extras != null && wrapQtAppsHook != null && wrapGAppsHook != null);
 
 stdenv.mkDerivation rec {
   pname = "vlc";
@@ -49,8 +50,9 @@ stdenv.mkDerivation rec {
     ++ optional jackSupport libjack2
     ++ optionals chromecastSupport [ protobuf libmicrodns ];
 
-  nativeBuildInputs = [ autoreconfHook perl pkgconfig removeReferencesTo ]
-    ++ optionals withQt5 [ wrapQtAppsHook ];
+    nativeBuildInputs =
+      [ autoreconfHook perl pkgconfig removeReferencesTo wrapGAppsHook ]
+      ++ optionals withQt5 [ wrapQtAppsHook ];
 
   enableParallelBuilding = true;
 
