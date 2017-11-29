From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt48: use tabs in the Makefile patch
Date: Wed, 29 Nov 2017 14:17:57 +0000
Message-ID: <32173.patch.bfaf7ae5aee2@nixpkgs.nixlore.dev>
In-Reply-To: <32173@nixpkgs.nixlore.dev>
References: <32173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32173/commits/bfaf7ae5aee2fdea952341911b68b54df7541c9c
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes application of the patch to a differently configured Qt.
---
 pkgs/development/libraries/qt-4.x/4.8/default.nix          | 2 +-
 pkgs/development/libraries/qt-4.x/4.8/parallel-build.patch | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
index a54860ff0ac8..a73f63bfb4bf 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/default.nix
+++ b/pkgs/development/libraries/qt-4.x/4.8/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
 
   postConfigure = ''
     echo "applying patch ${./parallel-build.patch}"
-    patch -p1 < ${./parallel-build.patch}
+    patch -p1 -i ${./parallel-build.patch}
   '';
 
   prefixKey = "-prefix ";
diff --git a/pkgs/development/libraries/qt-4.x/4.8/parallel-build.patch b/pkgs/development/libraries/qt-4.x/4.8/parallel-build.patch
index 5783543e8449..d471bb2a6653 100644
--- a/pkgs/development/libraries/qt-4.x/4.8/parallel-build.patch
+++ b/pkgs/development/libraries/qt-4.x/4.8/parallel-build.patch
@@ -1,6 +1,6 @@
 --- a/tools/designer/src/lib/Makefile
 +++ b/tools/designer/src/lib/Makefile
 @@ -7167,2 +7167,3 @@ compiler_moc_header_clean:
-                .uic/release-shared/ui_qtgradientviewdialog.h \
-+               .uic/release-shared/ui_qtgradientview.h \
-                ../../../shared/qtgradienteditor/qtgradientviewdialog.h
+ 		.uic/release-shared/ui_qtgradientviewdialog.h \
++		.uic/release-shared/ui_qtgradientview.h \
+ 		../../../shared/qtgradienteditor/qtgradientviewdialog.h
