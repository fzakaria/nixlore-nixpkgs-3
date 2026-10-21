From: "Marcos Kanagawa" <marcos@kanagawa.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emgucv: 4.13.0 -> 5.1.0
Date: Wed, 21 Oct 2026 16:21:33 +0000
Message-ID: <576909.patch.93b319cb6321@nixpkgs.nixlore.dev>
In-Reply-To: <576909@nixpkgs.nixlore.dev>
References: <576909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576909/commits/93b319cb632144c628871497c696875e8290d3c6
X-GitHub-Login: KanagawaMarcos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-5)
Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/em/emgucv/package.nix | 33 +++++++++++++++++++++++++-----
 1 file changed, 28 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/em/emgucv/package.nix b/pkgs/by-name/em/emgucv/package.nix
index 8770d9ef8673..0d4d6cdacb57 100644
--- a/pkgs/by-name/em/emgucv/package.nix
+++ b/pkgs/by-name/em/emgucv/package.nix
@@ -29,13 +29,13 @@ let
   opencv = fetchFromGitHub {
     owner = "emgucv";
     repo = "opencv";
-    rev = "156f87e379445f631f646ebb26b566114fa5074c";
-    hash = "sha256-JftBAzHsnk3U+6PZhk0/Q+5E8KHLNaYx69R+SE+Lr8U=";
+    rev = "18418a05a50eb971d613fb82be04a6cef5ba1148";
+    hash = "sha256-vgmJv+b+1lw8mpKwomTYTAUz4OJWYtIxUFpur7y+MnU=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "emgucv";
-  version = "4.13.0";
+  version = "5.1.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "emgucv";
     repo = "emgucv";
     tag = finalAttrs.version;
-    hash = "sha256-SDI+QWAK4bNtto4WkC7ii48MW9qlhJUdlfR50hhuk5Y=";
+    hash = "sha256-O+9opFpDmrmWgn0IvL1xbrBtMjMduOhNagCg5UlWw90=";
   };
 
   postUnpack = ''
@@ -64,6 +64,24 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace cmake/modules/CheckPlatform.cmake \
       --replace-fail "IF (UNIX AND NOT APPLE)" \
         "IF (FALSE)"
+
+    # OpenCV 5 dropped the legacy per-module umbrella headers.  EmguCV 5.0
+    # still includes a few of their old paths in the native wrapper and its
+    # smoke test.
+    find Emgu.CV.Extern tests -type f -exec sed -i \
+      -e 's#opencv2/core/core.hpp#opencv2/core.hpp#g' \
+      -e 's#opencv2/imgproc/imgproc.hpp#opencv2/imgproc.hpp#g' \
+      -e 's#opencv2/objdetect/objdetect.hpp#opencv2/objdetect.hpp#g' \
+      -e 's#opencv2/features2d/features2d.hpp#opencv2/features2d.hpp#g' \
+      -e 's#opencv2/highgui/highgui.hpp#opencv2/highgui.hpp#g' \
+      -e 's#opencv2/photo/photo.hpp#opencv2/photo.hpp#g' \
+      -e 's#opencv2/video/video.hpp#opencv2/video.hpp#g' \
+      -e 's#opencv2/ml/ml.hpp#opencv2/ml.hpp#g' \
+      -e 's#opencv2/calib3d/calib3d.hpp#opencv2/calib3d.hpp#g' \
+      -e 's#opencv2/imgcodecs/imgcodecs.hpp#opencv2/imgcodecs.hpp#g' \
+      -e 's#opencv2/videoio/videoio.hpp#opencv2/videoio.hpp#g' \
+      -e 's#opencv2/dnn/dnn.hpp#opencv2/dnn.hpp#g' \
+      {} +
   '';
 
   nativeBuildInputs = [
@@ -95,9 +113,14 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "EMGU_CV_EXAMPLE_BUILD" false)
 
     # mini profile
+    # OpenCV 5's imgproc module requires geometry and flann.  These are part
+    # of upstream's mini profile and provide the basic image operations the
+    # wrapper exposes.
+    (lib.cmakeBool "BUILD_opencv_flann" true)
+    (lib.cmakeBool "BUILD_opencv_geometry" true)
+    (lib.cmakeBool "BUILD_opencv_imgproc" true)
     (lib.cmakeBool "BUILD_opencv_dnn" false)
     (lib.cmakeBool "BUILD_opencv_features2d" false)
-    (lib.cmakeBool "BUILD_opencv_flann" false)
     (lib.cmakeBool "BUILD_opencv_gapi" false)
     (lib.cmakeBool "BUILD_opencv_ml" false)
     (lib.cmakeBool "BUILD_opencv_photo" false)
