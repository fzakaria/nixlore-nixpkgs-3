From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] olive-editor: 0.1.2 -> snapshot
Date: Wed, 08 Apr 2020 15:53:09 +0000
Message-ID: <84731.patch.82d941d2ca47@nixpkgs.nixlore.dev>
In-Reply-To: <84731@nixpkgs.nixlore.dev>
References: <84731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84731/commits/82d941d2ca4749427b2267c2971eaa3ca7c9d7a0
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not for merge: the current snapshot can be used to see some awesome
progress, but also sometimes crashes ;)
---
 .../video/olive-editor/default.nix             | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/video/olive-editor/default.nix b/pkgs/applications/video/olive-editor/default.nix
index 55c6149e7d03..e31698af8187 100644
--- a/pkgs/applications/video/olive-editor/default.nix
+++ b/pkgs/applications/video/olive-editor/default.nix
@@ -1,29 +1,33 @@
-{ stdenv, fetchFromGitHub, pkgconfig, which, qmake, mkDerivation,
-  qtbase, qtmultimedia, frei0r, opencolorio, ffmpeg-full,
-  CoreFoundation  }:
+{ stdenv, fetchFromGitHub, pkgconfig, which, cmake, mkDerivation,
+  qtbase, qtmultimedia, qt5,
+  frei0r, opencolorio, openimageio, openexr, ffmpeg-full, CoreFoundation  }:
 
 mkDerivation rec {
   pname = "olive-editor";
-  version = "0.1.2";
+  version = "snapshot-2020-04-08";
 
-  src = fetchFromGitHub {
+  src = /home/aengelen/dev/olive;
+  /*fetchFromGitHub {
     owner = "olive-editor";
     repo = "olive";
     rev = version;
     sha256 = "151g6jwhipgbq4llwib92sq23p1s9hm6avr7j4qq3bvykzrm8z1a";
-  };
+  };*/
 
   nativeBuildInputs = [
     pkgconfig
     which
-    qmake
+    cmake
   ];
 
   buildInputs = [
     ffmpeg-full
     frei0r
     opencolorio
+    openimageio
+    openexr
     qtbase
+    qt5.qttools.dev
     qtmultimedia
     qtmultimedia.dev
   ] ++ stdenv.lib.optional stdenv.isDarwin CoreFoundation;
