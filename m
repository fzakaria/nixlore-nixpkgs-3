From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qwtPlot3D: init at 0.2.7
Date: Thu, 25 Aug 2016 00:18:34 +0000
Message-ID: <17978.patch.a0d45b0cfc9e@nixpkgs.nixlore.dev>
In-Reply-To: <17978@nixpkgs.nixlore.dev>
References: <17978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17978/commits/a0d45b0cfc9e6d73a29176ab1fc9a8044f02955c
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/qwtPlot3D/default.nix           | 22 +++++++++++++++++++
 .../development/libraries/qwtPlot3D/glu.patch | 10 +++++++++
 .../libraries/qwtPlot3D/install.patch         | 16 ++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 4 files changed, 50 insertions(+)
 create mode 100644 pkgs/development/libraries/qwtPlot3D/default.nix
 create mode 100644 pkgs/development/libraries/qwtPlot3D/glu.patch
 create mode 100644 pkgs/development/libraries/qwtPlot3D/install.patch

diff --git a/pkgs/development/libraries/qwtPlot3D/default.nix b/pkgs/development/libraries/qwtPlot3D/default.nix
new file mode 100644
index 000000000000..e0fddfd62788
--- /dev/null
+++ b/pkgs/development/libraries/qwtPlot3D/default.nix
@@ -0,0 +1,22 @@
+{ stdenv, fetchurl, qt4, qmake4Hook, unzip, mesa_glu, gdb }:
+
+stdenv.mkDerivation rec {
+  version = "0.2.7";
+  name = "qwtPlot3D-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/qwtplot3d/qwtplot3d/qwtplot3d-${version}.zip";
+    sha256 = "1cdvn1rgj08izb21mm6mjkd07p9s5sl955l4qpdwgn35kl9rzzwj";
+  };
+
+  patches = [ ./glu.patch  ./install.patch ];
+
+  buildInputs = [ qt4 qmake4Hook unzip mesa_glu gdb ];
+
+  meta = with stdenv.lib; {
+    description = "A feature-rich Qt/OpenGL-based C++ programming library, providing essentially a bunch of 3D-widgets for programmers";
+    homepage = http://qwtplot3d.sourceforge.net/;
+    license = licenses.zlib;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/development/libraries/qwtPlot3D/glu.patch b/pkgs/development/libraries/qwtPlot3D/glu.patch
new file mode 100644
index 000000000000..0059cfde142e
--- /dev/null
+++ b/pkgs/development/libraries/qwtPlot3D/glu.patch
@@ -0,0 +1,10 @@
+--- a/include/qwt3d_openglhelper.h
++++ b/include/qwt3d_openglhelper.h
+@@ -5,6 +5,7 @@
+ #if QT_VERSION < 0x040000
+ #include <qgl.h>
+ #else
++#include <GL/glu.h>
+ #include <QtOpenGL/qgl.h>
+ #endif
+ 
diff --git a/pkgs/development/libraries/qwtPlot3D/install.patch b/pkgs/development/libraries/qwtPlot3D/install.patch
new file mode 100644
index 000000000000..5a59227e9e5e
--- /dev/null
+++ b/pkgs/development/libraries/qwtPlot3D/install.patch
@@ -0,0 +1,16 @@
+--- a/qwtplot3d.pro
++++ b/qwtplot3d.pro
+@@ -92,4 +92,11 @@
+   DEFINES += GL2PS_HAVE_ZLIB
+   win32:LIBS += zlib.lib
+ 	unix:LIBS  += -lz
+-}
+\ No newline at end of file
++}
++
++headers.files = $$HEADERS
++headers.path = /$(out)/include/qwtplot3d
++
++target.path = /$(out)/lib
++
++INSTALLS += headers target
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 329a30b8247f..06ae5c2cc79f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9246,6 +9246,8 @@ in
 
   qwt = callPackage ../development/libraries/qwt {};
 
+  qwtPlot3D = callPackage ../development/libraries/qwtPlot3D { };
+
   qxt = callPackage ../development/libraries/qxt {};
 
   rabbitmq-c = callPackage ../development/libraries/rabbitmq-c {};
