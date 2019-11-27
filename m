From: =?utf-8?q?Fabian_M=C3=B6ller?= <fabianm88@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] egl-wayland: fix build
Date: Wed, 27 Nov 2019 12:08:22 +0000
Message-ID: <74325.patch.46e98a907e0a@nixpkgs.nixlore.dev>
In-Reply-To: <74325@nixpkgs.nixlore.dev>
References: <74325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74325/commits/46e98a907e0aed4db2d56e8f66674554e58095f9
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add headers that got moved in #72999
---
 pkgs/development/libraries/egl-wayland/default.nix   |  6 ++++++
 .../libraries/egl-wayland/eglmesaext.patch           | 12 ++++++++++++
 2 files changed, 18 insertions(+)
 create mode 100644 pkgs/development/libraries/egl-wayland/eglmesaext.patch

diff --git a/pkgs/development/libraries/egl-wayland/default.nix b/pkgs/development/libraries/egl-wayland/default.nix
index b8fcbfb1c765..fa2c3687ba77 100644
--- a/pkgs/development/libraries/egl-wayland/default.nix
+++ b/pkgs/development/libraries/egl-wayland/default.nix
@@ -6,6 +6,7 @@
 , ninja
 , libX11
 , mesa
+, libGL
 , wayland
 }:
 
@@ -50,6 +51,10 @@ in stdenv.mkDerivation rec {
     sha256 = "0wvamjcfycd7rgk7v14g2rin55xin9rfkxmivyay3cm08vnl7y1d";
   };
 
+  # Add missing include
+  # https://github.com/NVIDIA/egl-wayland/pull/24
+  patches = [ ./eglmesaext.patch ];
+
   nativeBuildInputs = [
     meson
     ninja
@@ -60,6 +65,7 @@ in stdenv.mkDerivation rec {
     eglexternalplatform
     libX11
     mesa
+    libGL
     wayland
   ];
 
diff --git a/pkgs/development/libraries/egl-wayland/eglmesaext.patch b/pkgs/development/libraries/egl-wayland/eglmesaext.patch
new file mode 100644
index 000000000000..9384ecff9b0f
--- /dev/null
+++ b/pkgs/development/libraries/egl-wayland/eglmesaext.patch
@@ -0,0 +1,12 @@
+diff --git a/src/wayland-eglsurface.c b/src/wayland-eglsurface.c
+index 01c9cb3..45736b0 100644
+--- a/src/wayland-eglsurface.c
++++ b/src/wayland-eglsurface.c
+@@ -37,6 +37,7 @@
+ #include <sys/types.h>
+ #include <netinet/in.h>
+ #include <fcntl.h>
++#include <EGL/eglmesaext.h>
+ 
+ #define WL_EGL_WINDOW_DESTROY_CALLBACK_SINCE 3
+ 
