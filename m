From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qt5{9,11,12}: better pulseaudio 13 fix, unbreak qt59
Date: Tue, 19 Nov 2019 17:09:13 +0000
Message-ID: <73773.patch.7bf0903f9f15@nixpkgs.nixlore.dev>
In-Reply-To: <73773@nixpkgs.nixlore.dev>
References: <73773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73773/commits/7bf0903f9f155e686113f590573c516219078ce7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Besides unbreaking qt59.qtwebengine,
"better" since this uses official upstream fix for the issue.

May have implications about pulseaudio linked vs loaded,
in the direction of allowing stub usage (I think).
This restores behavior changed in the pulseaudio13 fix
that this commit replaces.

Fixes #72384.
---
 pkgs/development/libraries/qt-5/5.11/default.nix | 9 ++++++---
 pkgs/development/libraries/qt-5/5.12/default.nix | 8 +++++---
 pkgs/development/libraries/qt-5/5.9/default.nix  | 8 +++++---
 3 files changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.11/default.nix b/pkgs/development/libraries/qt-5/5.11/default.nix
index e22dc4dbae30..efbd4d3090a3 100644
--- a/pkgs/development/libraries/qt-5/5.11/default.nix
+++ b/pkgs/development/libraries/qt-5/5.11/default.nix
@@ -72,9 +72,12 @@ let
       # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/707
       # https://bugreports.qt.io/browse/QTBUG-77037
       (fetchpatch {
-        name = "fix-build-with-pulseaudio-13.0.patch";
-        url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/qtbug-77037-workaround.patch?h=packages/qt5-webengine&id=fc77d6b3d5ec74e421b58f199efceb2593cbf951";
-        sha256 = "1gv733qfdn9746nbqqxzyjx4ijjqkkb7zb71nxax49nna5bri3am";
+         # qtwebengine 5.11 is actually based on 65, but this does the job.
+        name = "fix-build-with-pulseaudio-13.0-for-61.patch";
+        url = "https://codereview.qt-project.org/gitweb?p=qt/qtwebengine-chromium.git;a=patch;h=3b5c9c313c5ecc93289d764200e1f222310c6f73";
+        sha256 = "0ackv7hxf733dmr7sd9ljhz43wqi1s0raz5f5ng6y9xdzk804zjd";
+        extraPrefix = "src/3rdparty/";
+        stripLen = 1;
       })
     ];
     qtwebkit = [ ./qtwebkit.patch ];
diff --git a/pkgs/development/libraries/qt-5/5.12/default.nix b/pkgs/development/libraries/qt-5/5.12/default.nix
index 9b6534c01b29..7c610ddffafe 100644
--- a/pkgs/development/libraries/qt-5/5.12/default.nix
+++ b/pkgs/development/libraries/qt-5/5.12/default.nix
@@ -75,9 +75,11 @@ let
       # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/707
       # https://bugreports.qt.io/browse/QTBUG-77037
       (fetchpatch {
-        name = "fix-build-with-pulseaudio-13.0.patch";
-        url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/qtbug-77037-workaround.patch?h=packages/qt5-webengine&id=fc77d6b3d5ec74e421b58f199efceb2593cbf951";
-        sha256 = "1gv733qfdn9746nbqqxzyjx4ijjqkkb7zb71nxax49nna5bri3am";
+        name = "fix-build-with-pulseaudio-13.0-for-73-based.patch";
+        url = "https://codereview.qt-project.org/gitweb?p=qt/qtwebengine-chromium.git;a=patch;h=b84e8682b312fb16b16ffb9591415067ceae69f8";
+        sha256 = "0lmvf0v7y55k9q0qgzm5mhggp752ayyb7kxhdxjfxx9yqd3din90";
+        extraPrefix = "src/3rdparty/";
+        stripLen = 1;
       })
       # patch for CVE-2019-13720, can be removed when it is included in the next upstream release
       # https://bugreports.qt.io/browse/QTBUG-1019226
diff --git a/pkgs/development/libraries/qt-5/5.9/default.nix b/pkgs/development/libraries/qt-5/5.9/default.nix
index 8854ed547001..9337348bbed1 100644
--- a/pkgs/development/libraries/qt-5/5.9/default.nix
+++ b/pkgs/development/libraries/qt-5/5.9/default.nix
@@ -58,9 +58,11 @@ let
       # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/issues/707
       # https://bugreports.qt.io/browse/QTBUG-77037
       (fetchpatch {
-        name = "fix-build-with-pulseaudio-13.0.patch";
-        url = "https://git.archlinux.org/svntogit/packages.git/plain/trunk/qtbug-77037-workaround.patch?h=packages/qt5-webengine&id=fc77d6b3d5ec74e421b58f199efceb2593cbf951";
-        sha256 = "1gv733qfdn9746nbqqxzyjx4ijjqkkb7zb71nxax49nna5bri3am";
+        name = "fix-build-with-pulseaudio-13.0-for-56-based.patch";
+        url = "https://codereview.qt-project.org/gitweb?p=qt/qtwebengine-chromium.git;a=patch;h=f6daf509b2ac3317b56dd257cd3cd88887ec62bd";
+        sha256 = "0ackv7hxf733dmr7sd9ljhz43wqi1s0raz5f5ng6y9xdzk804zjd";
+        extraPrefix = "src/3rdparty/";
+        stripLen = 1;
       })
     ] ++ optional stdenv.cc.isClang ./qtwebengine-clang-fix.patch
       ++ optional stdenv.isDarwin ./qtwebengine-darwin-no-platform-check.patch;
