From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freerdp: Add support for USB redirection
Date: Wed, 02 Jan 2019 14:54:14 +0000
Message-ID: <53202.patch.db57d0f7189a@nixpkgs.nixlore.dev>
In-Reply-To: <53202@nixpkgs.nixlore.dev>
References: <53202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53202/commits/db57d0f7189a33d1da625c73d1a9866c28f71c04
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/remote/freerdp/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/remote/freerdp/default.nix b/pkgs/applications/networking/remote/freerdp/default.nix
index 6512792dd2b0..27d8cc1be7bb 100644
--- a/pkgs/applications/networking/remote/freerdp/default.nix
+++ b/pkgs/applications/networking/remote/freerdp/default.nix
@@ -4,12 +4,14 @@
 , libxkbcommon, libxkbfile
 , wayland
 , gstreamer, gst-plugins-base, gst-plugins-good, libunwind, orc
+, libuuid, dbus-glib, libusb1
 , libpulseaudio ? null
 , cups ? null
 , pcsclite ? null
 , systemd ? null
 , buildServer ? true
 , optimize ? true
+, buildUsbRedirect ? false
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +42,8 @@ stdenv.mkDerivation rec {
     libX11 libXcursor libXdamage libXext libXi libXinerama libXrandr libXrender libXv
     libxkbcommon libxkbfile
     wayland
-  ] ++ optional stdenv.isLinux systemd;
+  ] ++ (optional stdenv.isLinux [ systemd ])
+    ++ (optional buildUsbRedirect [ libuuid dbus-glib libusb1 ]);
 
   nativeBuildInputs = [
     cmake pkgconfig
@@ -58,7 +61,8 @@ stdenv.mkDerivation rec {
     ++ optional (cups != null)                "-DWITH_CUPS=ON"
     ++ optional (pcsclite != null)            "-DWITH_PCSC=ON"
     ++ optional buildServer                   "-DWITH_SERVER=ON"
-    ++ optional (optimize && stdenv.isx86_64) "-DWITH_SSE2=ON";
+    ++ optional (optimize && stdenv.isx86_64) "-DWITH_SSE2=ON"
+    ++ optional buildUsbRedirect              "-DCHANNEL_URBDRC_CLIENT=ON";
 
   meta = with lib; {
     description = "A Remote Desktop Protocol Client";
