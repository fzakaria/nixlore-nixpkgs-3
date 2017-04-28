From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/32] qtbase: fill in configure flags
Date: Fri, 28 Apr 2017 11:02:56 +0000
Message-ID: <25285.patch.4bd911dcd68b@nixpkgs.nixlore.dev>
In-Reply-To: <25285@nixpkgs.nixlore.dev>
References: <25285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25285/commits/4bd911dcd68bdb5747beea47f4e962239438244e
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qt-5/5.8/qtbase/default.nix     | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
index 8c666c95bec7..719afe75a536 100644
--- a/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-5/5.8/qtbase/default.nix
@@ -105,7 +105,6 @@ stdenv.mkDerivation {
       "-accessibility"
       "-optimized-qmake"
       "-strip"
-      "-no-reduce-relocations"
       "-system-proxies"
       "-pkg-config"
     ]
@@ -151,22 +150,27 @@ stdenv.mkDerivation {
 
     ++ lib.optionals (!stdenv.isDarwin) [
       "-rpath"
-      "-glib"
+
+      "-system-xcb"
       "-xcb"
       "-qpa xcb"
-      ''-${lib.optionalString (cups == null) "no-"}cups''
+
+      "-system-xkbcommon"
+      "-libinput"
+      "-xkbcommon-evdev"
 
       "-no-eglfs"
-      "-no-directfb"
-      "-no-linuxfb"
+      "-no-gbm"
       "-no-kms"
+      "-no-linuxfb"
 
-      "-libinput"
+      ''-${lib.optionalString (cups == null) "no-"}cups''
+      "-dbus-linked"
+      "-glib"
       "-gtk"
+      "-inotify"
+      "-system-libjpeg"
       "-system-libpng"
-      "-system-xcb"
-      "-system-xkbcommon"
-      "-dbus-linked"
     ]
 
     ++ lib.optionals stdenv.isDarwin [
