From: "Benjamin Saunders" <ben.e.saunders@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vulkan-loader: 1.0.26.0 -> 1.0.30.0
Date: Thu, 27 Oct 2016 02:36:16 +0000
Message-ID: <19920.patch.2195f832e286@nixpkgs.nixlore.dev>
In-Reply-To: <19920@nixpkgs.nixlore.dev>
References: <19920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19920/commits/2195f832e2863418e97b0ea42bc3dd5cca01c414
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/vulkan-loader/default.nix       | 15 +++++---
 .../fix-wayland-build-backport.patch          | 38 +++++++++++++++++++
 2 files changed, 47 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/libraries/vulkan-loader/fix-wayland-build-backport.patch

diff --git a/pkgs/development/libraries/vulkan-loader/default.nix b/pkgs/development/libraries/vulkan-loader/default.nix
index 3e0f3fc935f5..708be5fa701c 100644
--- a/pkgs/development/libraries/vulkan-loader/default.nix
+++ b/pkgs/development/libraries/vulkan-loader/default.nix
@@ -4,12 +4,12 @@
 assert stdenv.system == "x86_64-linux";
 with stdenv.lib;
 let
-  version = "1.0.26.0";
+  version = "1.0.30.0";
   src = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "Vulkan-LoaderAndValidationLayers";
     rev = "sdk-${version}";
-    sha256 = "157m746hc76xrxd3qq0f44f5dy7pjbz8cx74ykqrlbc7rmpjpk58";
+    sha256 = "0zx9yck4w4s134wp9hjkgz3fndps3kkbw5v184mjaj79d64flk91";
   };
   driverLink = "/run/opengl-driver" + optionalString stdenv.isi686 "-32";
 in
@@ -27,6 +27,8 @@ stdenv.mkDerivation rec {
     checkRev glslang "${glslang.src.rev}"
   '';
 
+  patches = [ ./fix-wayland-build-backport.patch ]; # This can be removed after updating past 1.0.30
+
   postPatch = ''
     substituteInPlace loader/vk_loader_platform.h --replace '"/usr/"' '"${driverLink}/"'
   '';
@@ -38,24 +40,25 @@ stdenv.mkDerivation rec {
 
   cmakeFlags = [
     "-DBUILD_WSI_WAYLAND_SUPPORT=ON" # XLIB/XCB supported by default
+    "-DBUILD_TESTS=OFF"
   ];
 
   installPhase = ''
     mkdir -p "$out/lib"
-    cp layers/lib* "$out/lib"
-    cp loader/libvulkan.so* "$out/lib"
+    cp layers/lib* loader/libvulkan.so* libs/vkjson/libvkjson.a "$out/lib"
 
     mkdir -p $out/share/vulkan/explicit_layer.d
     for FILE in layers/*.json; do # */
-      jq ".layer.library_path = \"$out/\" + .layer.library_path[2:]" < $FILE > tmp.json
+      jq ".layer.library_path = \"$out/lib/\" + .layer.library_path[2:]" < $FILE > tmp.json
       mv tmp.json $FILE
     done
     cp layers/*.json "$out/share/vulkan/explicit_layer.d" #*/
 
     mkdir -p "$out/bin"
-    cp demos/vulkaninfo "$out/bin"
+    cp demos/vulkaninfo libs/vkjson/vkjson_info "$out/bin"
 
     cp -r ../include "$out/include"
+    cp ../libs/vkjson/vkjson.h "$out/include/vulkan"
   '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/libraries/vulkan-loader/fix-wayland-build-backport.patch b/pkgs/development/libraries/vulkan-loader/fix-wayland-build-backport.patch
new file mode 100644
index 000000000000..feb6bf70dfac
--- /dev/null
+++ b/pkgs/development/libraries/vulkan-loader/fix-wayland-build-backport.patch
@@ -0,0 +1,38 @@
+commit bf251db8ed4672a6ea86b9daa0df9d9891d665c1
+Author: Jeremy Hayes <jeremy@lunarg.com>
+Date:   Fri Oct 14 15:09:35 2016 -0600
+
+    demos: fix cubepp on wayland errors
+    
+    Change-Id: I74fe07d170ee0e403357a018554ac9d6c754b6b5
+
+diff --git a/demos/cube.cpp b/demos/cube.cpp
+index 8d410bf..a0c7c47 100644
+--- a/demos/cube.cpp
++++ b/demos/cube.cpp
+@@ -2823,18 +2823,18 @@ int WINAPI WinMain(HINSTANCE hInstance, HINSTANCE hPrevInstance, LPSTR pCmdLine,
+ #elif __linux__
+ 
+ #if defined(VK_USE_PLATFORM_WAYLAND_KHR)
+-static void handle_ping(void *data UNUSED, wl_shell_surface *shell_surface,
++static void handle_ping(void *data, wl_shell_surface *shell_surface,
+                         uint32_t serial) {
+     wl_shell_surface_pong(shell_surface, serial);
+ }
+ 
+-static void handle_configure(void *data UNUSED,
+-                             wl_shell_surface *shell_surface UNUSED,
+-                             uint32_t edges UNUSED, int32_t width UNUSED,
+-                             int32_t height UNUSED) {}
++static void handle_configure(void *data,
++                             wl_shell_surface *shell_surface,
++                             uint32_t edges, int32_t width,
++                             int32_t height) {}
+ 
+-static void handle_popup_done(void *data UNUSED,
+-                              wl_shell_surface *shell_surface UNUSED) {}
++static void handle_popup_done(void *data,
++                              wl_shell_surface *shell_surface) {}
+ 
+ static const wl_shell_surface_listener shell_surface_listener = {
+     handle_ping, handle_configure, handle_popup_done};
