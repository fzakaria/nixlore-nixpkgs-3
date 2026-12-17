From: "SHADOW-x78" <107577376+shadow-x78@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] orbiscreen: format with nixfmt
Date: Thu, 17 Dec 2026 20:43:19 +0000
Message-ID: <603919.patch.08460c1cdc31@nixpkgs.nixlore.dev>
In-Reply-To: <603919@nixpkgs.nixlore.dev>
References: <603919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603919/commits/08460c1cdc31cb6aa85d3d12a2879a59a1cc9fbe
X-GitHub-Login: shadow-x78
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orbiscreen/package.nix | 46 ++++++++++++++++----------
 1 file changed, 29 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/or/orbiscreen/package.nix b/pkgs/by-name/or/orbiscreen/package.nix
index c15b4997fb3e..da9e143ad5db 100644
--- a/pkgs/by-name/or/orbiscreen/package.nix
+++ b/pkgs/by-name/or/orbiscreen/package.nix
@@ -1,18 +1,19 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, cmake
-, qt6
-, gst_all_1
-, libxkbcommon
-, wayland
-, wayland-protocols
-, libGL
-, libdrm
-, pipewire
-, pulseaudio
-, makeWrapper
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  cmake,
+  qt6,
+  gst_all_1,
+  libxkbcommon,
+  wayland,
+  wayland-protocols,
+  libGL,
+  libdrm,
+  pipewire,
+  pulseaudio,
+  makeWrapper,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -87,11 +88,22 @@ rustPlatform.buildRustPackage rec {
   postFixup = ''
     wrapProgram "$out/bin/orbiscreen" \
       --set ORBISCREEN_CLIENT_DIR "$out/share/orbiscreen/client" \
-      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${lib.makeSearchPath "lib/gstreamer-1.0" [ gst_all_1.gstreamer gst_all_1.gst-plugins-base gst_all_1.gst-plugins-good gst_all_1.gst-plugins-bad gst_all_1.gst-plugins-ugly gst_all_1.gst-libav ]}"
+      --prefix GST_PLUGIN_SYSTEM_PATH_1_0 : "${
+        lib.makeSearchPath "lib/gstreamer-1.0" [
+          gst_all_1.gstreamer
+          gst_all_1.gst-plugins-base
+          gst_all_1.gst-plugins-good
+          gst_all_1.gst-plugins-bad
+          gst_all_1.gst-plugins-ugly
+          gst_all_1.gst-libav
+        ]
+      }"
   '';
 
   qtWrapperArgs = [
-    "--set" "ORBISCREEN_CLIENT_DIR" "$out/share/orbiscreen/client"
+    "--set"
+    "ORBISCREEN_CLIENT_DIR"
+    "$out/share/orbiscreen/client"
   ];
 
   doCheck = false;
