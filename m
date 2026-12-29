From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qreactor: rename to qt-reactor
Date: Tue, 29 Dec 2026 21:14:03 +0000
Message-ID: <609126.patch.999455265d94@nixpkgs.nixlore.dev>
In-Reply-To: <609126@nixpkgs.nixlore.dev>
References: <609126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609126/commits/999455265d945e4707e492a3bf3470f318bdc925
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

part of #608011
---
 pkgs/by-name/in/inkcut/package.nix            |  2 +-
 .../python-modules/qreactor/default.nix       | 42 -------------------
 .../python-modules/qt-reactor/default.nix     | 42 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 5 files changed, 46 insertions(+), 45 deletions(-)
 delete mode 100644 pkgs/development/python-modules/qreactor/default.nix
 create mode 100644 pkgs/development/python-modules/qt-reactor/default.nix

diff --git a/pkgs/by-name/in/inkcut/package.nix b/pkgs/by-name/in/inkcut/package.nix
index 490f1beca56a..11dce158d80a 100644
--- a/pkgs/by-name/in/inkcut/package.nix
+++ b/pkgs/by-name/in/inkcut/package.nix
@@ -33,7 +33,7 @@ python3.pkgs.buildPythonApplication rec {
     enamlx
     twisted
     lxml
-    qreactor
+    qt-reactor
     jsonpickle
     pyserial
     pycups
diff --git a/pkgs/development/python-modules/qreactor/default.nix b/pkgs/development/python-modules/qreactor/default.nix
deleted file mode 100644
index edcecbe5344e..000000000000
--- a/pkgs/development/python-modules/qreactor/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  setuptools,
-  twisted,
-  qtpy,
-  pyqt6,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "qreactor-unstable";
-  version = "0.6.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "frmdstryr";
-    repo = "qt-reactor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-VLd7iOfA5SKjLwL/89BpPamqK7GQf7F2JscxZQI/CE4=";
-  };
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    twisted
-    qtpy
-  ];
-
-  nativeCheckInputs = [ pyqt6 ];
-
-  pythonImportsCheck = [ "qreactor" ];
-
-  meta = {
-    homepage = "https://github.com/frmdstryr/qt-reactor";
-    description = "Twisted and PyQt5/qtpy eventloop integration base";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ raboof ];
-  };
-})
diff --git a/pkgs/development/python-modules/qt-reactor/default.nix b/pkgs/development/python-modules/qt-reactor/default.nix
new file mode 100644
index 000000000000..d8a0df4054d4
--- /dev/null
+++ b/pkgs/development/python-modules/qt-reactor/default.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  twisted,
+  qtpy,
+  pyqt6,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "qt-reactor";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "frmdstryr";
+    repo = "qt-reactor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-VLd7iOfA5SKjLwL/89BpPamqK7GQf7F2JscxZQI/CE4=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    twisted
+    qtpy
+  ];
+
+  nativeCheckInputs = [ pyqt6 ];
+
+  pythonImportsCheck = [ "qreactor" ];
+
+  meta = {
+    homepage = "https://github.com/frmdstryr/qt-reactor";
+    description = "Twisted and PyQt5/qtpy eventloop integration base";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ raboof ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 4591f2d7162b..399406d1e3b1 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -733,6 +733,7 @@ mapAliases {
   qiskit-ignis = throw "qiskit-ignis has been removed, since it was deprecated upstream"; # added 2025-09-13
   qiskit-terra = throw "qiskit-terra has been removed, since it was deprecated upstream."; # added 2025-09-13
   qnap-qsw = throw "'qnap-qsw' has been replaced by 'aioqsw'"; # added 2025-12-17
+  qreactor = warnAlias "'qreactor' has been renamed to 'qt-reactor'" qt-reactor; # added 2026-12-29
   qscintilla-qt5 = warnAlias "'qscintilla-qt5' has been renamed to 'qscintilla'" qscintilla; # added 2026-07-24
   qscintilla-qt6 = warnAlias "'qscintilla-qt6' has been renamed to 'pyqt6-qscintilla'" pyqt6-qscintilla; # added 2026-07-24
   Quandl = throw "'Quandl' has been renamed to/replaced by 'quandl'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5c34845ec436..66145f2b9634 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18220,8 +18220,6 @@ self: super: with self; {
 
   qrcodegen = callPackage ../development/python-modules/qrcodegen { qrcodegen = pkgs.qrcodegen; };
 
-  qreactor = callPackage ../development/python-modules/qreactor { };
-
   qscintilla = callPackage ../development/python-modules/qscintilla {
     useQt6 = false;
   };
@@ -18230,6 +18228,8 @@ self: super: with self; {
 
   qt-material = callPackage ../development/python-modules/qt-material { };
 
+  qt-reactor = callPackage ../development/python-modules/qt-reactor { };
+
   qt5reactor = callPackage ../development/python-modules/qt5reactor { };
 
   qt6 = pkgs.qt6.override { python3 = self.python; };
