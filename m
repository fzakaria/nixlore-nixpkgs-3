From: "Christophe Raffalli" <raffalli@univ-savoie.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weston cleaning, now compiles
Date: Wed, 19 Jun 2013 02:18:23 +0000
Message-ID: <649.patch.4e90b210df3b@nixpkgs.nixlore.dev>
In-Reply-To: <649@nixpkgs.nixlore.dev>
References: <649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/649/commits/4e90b210df3b30c58b04538508d7ecace8aea4c7
X-GitHub-Login: craff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/weston/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/weston/default.nix b/pkgs/applications/window-managers/weston/default.nix
index c5e3942301c7..ad42a8ce4f48 100644
--- a/pkgs/applications/window-managers/weston/default.nix
+++ b/pkgs/applications/window-managers/weston/default.nix
@@ -25,10 +25,11 @@ stdenv.mkDerivation rec {
     export LIBUNWIND_CFLAGS='-I${libunwind}/include'
     export LIBUNWIND_LIBS='-L${libunwind}/lib -lunwind'
     export COMPOSITOR_CFLAGS='-I${wayland}/include'
-    export COMPOSITOR_LIBS='-L${wayland}/lib -lwayland-server -lwayland-cursor' 
+    export COMPOSITOR_LIBS='-L${wayland}/lib -lwayland-server -lwayland-cursor'
     export SIMPLE_EGL_CLIENT_CFLAGS='-I${wayland}/include'
     export SIMPLE_EGL_CLIENT_LIBS='-L${wayland}/lib -lwayland-client -lwayland-cursor'
-    export NIX_LDFLAGS="$NIX_LDFLAGS -lGL -lEGL -lwayland-egl -lGLESv2 -lpixman-1 -lxkbcommon"
+#    export PIXMAN_LIBS='-lpixman-1'
+    export LIBS="$LIBS -lGL -lEGL -lwayland-egl -lGLESv2 -lxkbcommon -lpixman-1"
     export C_INCLUDE_PATH='${libdrm}/include/libdrm:${libdrm}/include/libkms'
     autoreconf -vfi
   '';
