From: "Matthew Bauer" <mjbauer95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] firefox: update darwin frameworks
Date: Sun, 19 Nov 2017 00:29:33 +0000
Message-ID: <31809.patch.d82b15834ab9@nixpkgs.nixlore.dev>
In-Reply-To: <31809@nixpkgs.nixlore.dev>
References: <31809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31809/commits/d82b15834ab945d0d68c6e6e0e180c01f0b18be2
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also fix missing sincos issue
(see issue #31725)
---
 .../networking/browsers/firefox/common.nix    | 26 ++++++++++++++++++-
 1 file changed, 25 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
index c15339f45070..96e5650a43d6 100644
--- a/pkgs/applications/networking/browsers/firefox/common.nix
+++ b/pkgs/applications/networking/browsers/firefox/common.nix
@@ -67,6 +67,9 @@ stdenv.mkDerivation (rec {
     # See NixOS/nixpkgs#27370
     substituteInPlace build/moz.configure/rust.configure \
       --replace staticlib cdylib
+    # see NixOS/nixpkgs#31725
+    substituteInPlace js/src/jsmath.cpp \
+      --replace "defined(HAVE___SINCOS)" 0
   '';
 
   buildInputs = [
@@ -86,7 +89,28 @@ stdenv.mkDerivation (rec {
   ++ lib.optionals ffmpegSupport [ gstreamer gst-plugins-base ]
   ++ lib.optional  gtk3Support gtk3
   ++ lib.optional  gssSupport kerberos
-  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [ CoreMedia xcbuild ]);
+
+  # lots of frameworks to make sure we have everything
+  ++ lib.optionals stdenv.isDarwin (with darwin.apple_sdk.frameworks; [
+    xcbuild
+    CoreMedia
+    ExceptionHandling
+    CoreLocation
+    QuartzCore
+    Cocoa
+    OpenGL
+    Security
+    ServiceManagement
+    AudioUnit
+    AudioToolbox
+    CoreAudio
+    Carbon
+    AddressBook
+    SystemConfiguration
+    AVFoundation
+    CoreFoundation
+    CoreServices
+  ]);
 
   dontUseXcbuild = true;
 
