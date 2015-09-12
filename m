From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] qt5: add -examplesdir configure flag
Date: Sat, 12 Sep 2015 09:32:48 +0000
Message-ID: <9817.patch.c8e00182c9b1@nixpkgs.nixlore.dev>
In-Reply-To: <9817@nixpkgs.nixlore.dev>
References: <9817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9817/commits/c8e00182c9b10041291dd0ccd02207350c42431a
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to put examples into a sensible location;
$out/share/doc/qt5/examples, instead of $out/examples. This should (in
theory) also make 'qt-env' find the examples, because it picks up /share
but not /examples from the underlying modules.
---
 pkgs/development/libraries/qt-5/5.4/qtbase.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-5/5.4/qtbase.nix b/pkgs/development/libraries/qt-5/5.4/qtbase.nix
index 30d53eb874be..70e84ce43893 100644
--- a/pkgs/development/libraries/qt-5/5.4/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/5.4/qtbase.nix
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     sed -i 's/PATHS.*NO_DEFAULT_PATH//' "qtbase/mkspecs/features/data/cmake/Qt5BasicConfig.cmake.in"
 
     export configureFlags+="-plugindir $out/lib/qt5/plugins -importdir $out/lib/qt5/imports -qmldir $out/lib/qt5/qml"
-    export configureFlags+=" -docdir $out/share/doc/qt5"
+    export configureFlags+=" -docdir $out/share/doc/qt5 -examplesdir $out/share/doc/qt5/examples"
   '';
 
   prefixKey = "-prefix ";
