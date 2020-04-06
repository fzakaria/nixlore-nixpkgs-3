From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] qstopmotion: use libsForQt5.callPackage properly
Date: Mon, 06 Apr 2020 07:38:56 +0000
Message-ID: <84449.patch.f0b1ace47346@nixpkgs.nixlore.dev>
In-Reply-To: <84449@nixpkgs.nixlore.dev>
References: <84449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84449/commits/f0b1ace47346edeaade2e271227a5288128e1f8f
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/video/qstopmotion/default.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/qstopmotion/default.nix b/pkgs/applications/video/qstopmotion/default.nix
index ec1df91bbfc3..4491e7a1574c 100644
--- a/pkgs/applications/video/qstopmotion/default.nix
+++ b/pkgs/applications/video/qstopmotion/default.nix
@@ -1,7 +1,11 @@
 { stdenv
 , mkDerivation
 , fetchurl
-, qt5
+, qtbase
+, qtmultimedia
+, qtquickcontrols
+, qtimageformats
+, qtxmlpatterns
 , ffmpeg
 , guvcview
 , cmake
@@ -27,18 +31,18 @@ mkDerivation rec {
     sha256 = "03r6jxyq0bak2vsy2b78nk27m7fm96hnl8cx11l3l17704j4iglh";
   };
 
-  buildInputs = with qt5; [
+  buildInputs = [
+    qtbase
+    qtmultimedia
+    qtquickcontrols
+    qtimageformats
+    qtxmlpatterns
     v4l-utils
     libv4l
     pcre
-    qtbase
-    qtmultimedia
     ffmpeg
     guvcview
     qwt
-    qtquickcontrols
-    qtimageformats
-    qtxmlpatterns
   ];
 
   nativeBuildInputs = [
