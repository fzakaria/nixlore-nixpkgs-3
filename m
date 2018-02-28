From: "Anthony Cowley" <acowley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencv3: Fix pkg-config lib path
Date: Wed, 28 Feb 2018 01:56:26 +0000
Message-ID: <35909.patch.cab610f12114@nixpkgs.nixlore.dev>
In-Reply-To: <35909@nixpkgs.nixlore.dev>
References: <35909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35909/commits/cab610f121144b7d16cfae52e42b96193bb53078
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #35886
---
 pkgs/development/libraries/opencv/3.x.nix     |  2 ++
 .../opencv/pkg-config-lib-path.patch          | 29 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/development/libraries/opencv/pkg-config-lib-path.patch

diff --git a/pkgs/development/libraries/opencv/3.x.nix b/pkgs/development/libraries/opencv/3.x.nix
index 356e1e336ac2..6cc6f5cda707 100644
--- a/pkgs/development/libraries/opencv/3.x.nix
+++ b/pkgs/development/libraries/opencv/3.x.nix
@@ -152,6 +152,8 @@ stdenv.mkDerivation rec {
   inherit version src;
 
   patches = [
+    ./pkg-config-lib-path.patch
+
     # Fix for: https://github.com/opencv/opencv/issues/10474
     (fetchpatch {
       url = "https://github.com/opencv/opencv/commit/ea5a3e557f93844fdb5e54e3e8acfc5f61c6fd9f.patch";
diff --git a/pkgs/development/libraries/opencv/pkg-config-lib-path.patch b/pkgs/development/libraries/opencv/pkg-config-lib-path.patch
new file mode 100644
index 000000000000..feaa826ca38a
--- /dev/null
+++ b/pkgs/development/libraries/opencv/pkg-config-lib-path.patch
@@ -0,0 +1,29 @@
+diff -ruN a/cmake/OpenCVGenPkgconfig.cmake b/cmake/OpenCVGenPkgconfig.cmake
+--- a/cmake/OpenCVGenPkgconfig.cmake	2018-02-27 15:39:00.000000000 -0500
++++ b/cmake/OpenCVGenPkgconfig.cmake	2018-02-27 17:31:56.000000000 -0500
+@@ -124,14 +124,14 @@
+ ocv_list_unique(_3rdparty)
+ 
+ set(OPENCV_PC_LIBS
+-  "-L\${exec_prefix}/${OPENCV_LIB_INSTALL_PATH}"
++  "-L${OPENCV_LIB_INSTALL_PATH}"
+   "${_modules}"
+ )
+ if(BUILD_SHARED_LIBS)
+   set(OPENCV_PC_LIBS_PRIVATE "${_extra}")
+ else()
+   set(OPENCV_PC_LIBS_PRIVATE
+-    "-L\${exec_prefix}/${OPENCV_3P_LIB_INSTALL_PATH}"
++    "-L${OPENCV_3P_LIB_INSTALL_PATH}"
+     "${_3rdparty}"
+     "${_extra}"
+   )
+@@ -142,7 +142,7 @@
+ #generate the .pc file
+ set(prefix      "${CMAKE_INSTALL_PREFIX}")
+ set(exec_prefix "\${prefix}")
+-set(libdir      "\${exec_prefix}/${OPENCV_LIB_INSTALL_PATH}")
++set(libdir      "${OPENCV_LIB_INSTALL_PATH}")
+ set(includedir  "\${prefix}/${OPENCV_INCLUDE_INSTALL_PATH}")
+ 
+ configure_file("${OpenCV_SOURCE_DIR}/cmake/templates/opencv-XXX.pc.in"
