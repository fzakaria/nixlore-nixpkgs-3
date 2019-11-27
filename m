From: =?utf-8?q?Tor_Hedin_Br=C3=B8nner?= <torhedinbronner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland: fix build
Date: Wed, 27 Nov 2019 11:57:34 +0000
Message-ID: <74322.patch.556348f68fe0@nixpkgs.nixlore.dev>
In-Reply-To: <74322@nixpkgs.nixlore.dev>
References: <74322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74322/commits/556348f68fe00e4603295bac27b64eb592e2392d
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mesa-19.2.2 removed a bunch a headers, so we need mesa_glu and an
upstream fix for missing GLVND headers.
---
 pkgs/development/libraries/egl-wayland/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
index b8fcbfb1c765..43ccc184f3df 100644
--- a/pkgs/development/libraries/egl-wayland/default.nix
+++ b/pkgs/development/libraries/egl-wayland/default.nix
@@ -5,8 +5,9 @@
 , meson
 , ninja
 , libX11
-, mesa
+, mesa_glu
 , wayland
+, fetchpatch
 }:
 
 let
@@ -50,6 +51,14 @@ in stdenv.mkDerivation rec {
     sha256 = "0wvamjcfycd7rgk7v14g2rin55xin9rfkxmivyay3cm08vnl7y1d";
   };
 
+  patches = [
+    # https://github.com/NVIDIA/egl-wayland/pull/24
+    (fetchpatch {
+      url = "https://github.com/NVIDIA/egl-wayland/commit/1f0230f5c41722d8ec0df2828e97188ffd0a11eb.patch";
+      sha256 = "16dgbm6gzaa6jx7fg9fy1sjpfhfp3r7036zri5q7kq1q02w3yhcm";
+    })
+  ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -59,7 +68,7 @@ in stdenv.mkDerivation rec {
   buildInputs = [
     eglexternalplatform
     libX11
-    mesa
+    mesa_glu
     wayland
   ];
 
