From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.qscintilla: Enable for python 3.
Date: Wed, 28 Mar 2018 23:10:50 +0000
Message-ID: <38022.patch.f43d3bd9d67d@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022/commits/f43d3bd9d67dbc495d93c48f0d300bde33964406
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the recommended configuration for python 3 and qt5. The config
used for python 2 and qt 4 is unchanged from before.
---
 .../python-modules/qscintilla/base.nix        | 15 +++++++
 .../python-modules/qscintilla/default.nix     | 28 ++++++++++++
 .../python-modules/qscintilla/py3k.nix        | 36 +++++++++++++++
 .../qscintilla/qscintilla-pyqt5-widgets.patch | 12 +++++
 pkgs/top-level/python-packages.nix            | 45 +++++--------------
 5 files changed, 103 insertions(+), 33 deletions(-)
 create mode 100644 pkgs/development/python-modules/qscintilla/base.nix
 create mode 100644 pkgs/development/python-modules/qscintilla/default.nix
 create mode 100644 pkgs/development/python-modules/qscintilla/py3k.nix
 create mode 100644 pkgs/development/python-modules/qscintilla/qscintilla-pyqt5-widgets.patch

diff --git a/pkgs/development/python-modules/qscintilla/base.nix b/pkgs/development/python-modules/qscintilla/base.nix
new file mode 100644
index 000000000000..5e1e85f4ccba
--- /dev/null
+++ b/pkgs/development/python-modules/qscintilla/base.nix
@@ -0,0 +1,15 @@
+{ lib
+, qscintillaCpp
+}: rec {
+  name = "qscintilla-${version}";
+  version = qscintillaCpp.version;
+  format = "other";
+  src = qscintillaCpp.src;
+
+  meta = with lib; {
+    description = "A Python binding to QScintilla, Qt based text editing control";
+    license = licenses.lgpl21Plus;
+    maintainers = with maintainers; [ danbst ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/development/python-modules/qscintilla/default.nix b/pkgs/development/python-modules/qscintilla/default.nix
new file mode 100644
index 000000000000..85c0c3bebdbe
--- /dev/null
+++ b/pkgs/development/python-modules/qscintilla/default.nix
@@ -0,0 +1,28 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+, qscintillaCpp
+, lndir
+, pyqt4
+}:
+
+let base = import ./base.nix { inherit lib qscintillaCpp; };
+in buildPythonPackage (base // rec {
+  buildInputs = [ lndir pyqt4.qt qscintillaCpp ];
+  propagatedBuildInputs = [ pyqt4 ];
+
+  # TODO: with qscintilla 2.10 this will have to use configure.py
+  preConfigure = ''
+    mkdir -p $out
+    lndir ${pyqt4} $out
+    rm -rf "$out/nix-support"
+    cd Python
+    ${python.executable} ./configure-old.py \
+        --destdir $out/lib/${python.libPrefix}/site-packages/PyQt4 \
+        --apidir $out/api/${python.libPrefix} \
+        -n ${qscintillaCpp}/include \
+        -o ${qscintillaCpp}/lib \
+        --sipdir $out/share/sip
+  '';
+})
diff --git a/pkgs/development/python-modules/qscintilla/py3k.nix b/pkgs/development/python-modules/qscintilla/py3k.nix
new file mode 100644
index 000000000000..7492e7031d02
--- /dev/null
+++ b/pkgs/development/python-modules/qscintilla/py3k.nix
@@ -0,0 +1,36 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, python
+, libsForQt5
+, lndir
+, pyqt5
+, qt5
+}:
+
+let
+  qscintillaCpp = libsForQt5.qscintilla;
+  base = import ./base.nix { inherit lib qscintillaCpp; };
+in buildPythonPackage (base // {
+  buildInputs = [ lndir qt5.qtbase qscintillaCpp ];
+  propagatedBuildInputs = [ pyqt5 ];
+
+  # a dependency on QT's widget module is missing.
+  patches = [ ./qscintilla-pyqt5-widgets.patch ];
+
+  preConfigure = ''
+    mkdir -p $out
+    lndir ${pyqt5} $out
+    rm -rf "$out/nix-support"
+    cd Python
+    ${python.executable} ./configure.py \
+        --pyqt=PyQt5 \
+        --destdir=$out/lib/${python.libPrefix}/site-packages/PyQt5 \
+        --stubsdir=$out/lib/${python.libPrefix}/site-packages/PyQt5 \
+        --apidir=$out/api/${python.libPrefix} \
+        --qsci-incdir=${qscintillaCpp}/include \
+        --qsci-libdir=${qscintillaCpp}/lib \
+        --pyqt-sipdir=${pyqt5}/share/sip/PyQt5 \
+        --qsci-sipdir=$out/share/sip/PyQt5
+  '';
+})
diff --git a/pkgs/development/python-modules/qscintilla/qscintilla-pyqt5-widgets.patch b/pkgs/development/python-modules/qscintilla/qscintilla-pyqt5-widgets.patch
new file mode 100644
index 000000000000..6c4b7bd72f3e
--- /dev/null
+++ b/pkgs/development/python-modules/qscintilla/qscintilla-pyqt5-widgets.patch
@@ -0,0 +1,12 @@
+diff -u -r orig/Python/configure.py QScintilla_gpl-2.10.3/Python/configure.py
+--- orig/Python/configure.py    2018-03-26 17:29:11.070069140 -0700
++++ QScintilla_gpl-2.10.3/Python/configure.py   2018-03-26 17:29:30.304262024 -0700
+@@ -314,6 +314,8 @@
+         if target_configuration.qsci_features_dir is not None:
+                      os.environ['QMAKEFEATURES'] = target_configuration.qsci_features_dir
+
++        qmake['QT'] = 'widgets printsupport'
++
+         return qmake
+
+     @staticmethod
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 849b0abe5e74..23c468bccfe6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8815,7 +8815,7 @@ in {
   keyutils = callPackage ../development/python-modules/keyutils { };
 
   klein = callPackage ../development/python-modules/klein { };
- 
+
   koji = callPackage ../development/python-modules/koji { };
 
   kombu = buildPythonPackage rec {
@@ -14045,38 +14045,17 @@ in {
   # alias for an older package which did not support Python 3
   Quandl = callPackage ../development/python-modules/quandl { };
 
-  qscintilla = disabledIf (isPy3k || isPyPy)
-    (buildPythonPackage rec {
-      # TODO: Qt5 support
-      name = "qscintilla-${version}";
-      version = pkgs.qscintilla.version;
-      format = "other";
-
-      src = pkgs.qscintilla.src;
-
-      buildInputs = with self; [ pkgs.xorg.lndir pyqt4.qt pyqt4 ];
-
-      preConfigure = ''
-        mkdir -p $out
-        lndir ${self.pyqt4} $out
-        rm -rf "$out/nix-support"
-        cd Python
-        ${python.executable} ./configure-old.py \
-            --destdir $out/lib/${python.libPrefix}/site-packages/PyQt4 \
-            --apidir $out/api/${python.libPrefix} \
-            -n ${pkgs.qscintilla}/include \
-            -o ${pkgs.qscintilla}/lib \
-            --sipdir $out/share/sip
-      '';
-
-      meta = with stdenv.lib; {
-        description = "A Python binding to QScintilla, Qt based text editing control";
-        license = licenses.lgpl21Plus;
-        maintainers = with maintainers; [ danbst ];
-        platforms = platforms.linux;
-      };
-    });
-
+  qscintilla =
+    if isPy3k then
+      callPackage ../development/python-modules/qscintilla/py3k.nix {
+        lndir = pkgs.xorg.lndir;
+      }
+    else disabledIf isPyPy (
+      callPackage ../development/python-modules/qscintilla {
+        qscintillaCpp = pkgs.qscintilla;
+        lndir = pkgs.xorg.lndir;
+      }
+    );
 
   qserve = buildPythonPackage rec {
     name = "qserve-0.2.8";
