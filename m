From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] correct naming for multiple versions in nixpkgs, also removed excess test deps from spyder
Date: Fri, 14 Feb 2020 03:17:25 +0000
Message-ID: <80084.patch.ff7ea948ed30@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/ff7ea948ed30e0bf59ab423a690096a9d17bba47
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../graphics/cq-editor/default.nix            |  2 +-
 .../python-jsonrpc-server/default.nix         |  5 +-
 .../python-language-server/default.nix        |  9 ++-
 .../python-modules/spyder-kernels/0.5.nix     | 30 ++++++++
 .../spyder-kernels/spyder-kernels_0_5_2.nix   | 30 --------
 pkgs/development/python-modules/spyder/3.nix  | 70 +++++++++++++++++++
 .../python-modules/spyder/default.nix         |  4 +-
 .../python-modules/spyder/spyder_3_3_4.nix    | 70 -------------------
 pkgs/top-level/python-packages.nix            |  4 +-
 9 files changed, 113 insertions(+), 111 deletions(-)
 create mode 100644 pkgs/development/python-modules/spyder-kernels/0.5.nix
 delete mode 100644 pkgs/development/python-modules/spyder-kernels/spyder-kernels_0_5_2.nix
 create mode 100644 pkgs/development/python-modules/spyder/3.nix
 delete mode 100644 pkgs/development/python-modules/spyder/spyder_3_3_4.nix

diff --git a/pkgs/applications/graphics/cq-editor/default.nix b/pkgs/applications/graphics/cq-editor/default.nix
index 6f9ca50c1d2c..a6b35b1d8ea6 100644
--- a/pkgs/applications/graphics/cq-editor/default.nix
+++ b/pkgs/applications/graphics/cq-editor/default.nix
@@ -21,7 +21,7 @@ mkDerivationWith python3Packages.buildPythonApplication rec {
     pyqt5
     pyparsing
     pyqtgraph
-    spyder_3_3_4
+    spyder_3
     pathpy
     qtconsole
     requests
diff --git a/pkgs/development/python-modules/python-jsonrpc-server/default.nix b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
index f6639b375023..000a4b11cf5a 100644
--- a/pkgs/development/python-modules/python-jsonrpc-server/default.nix
+++ b/pkgs/development/python-modules/python-jsonrpc-server/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder
+{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, pythonAtLeast
 , pytest, mock, pytestcov, coverage
 , future, futures, ujson
 }:
@@ -7,6 +7,9 @@ buildPythonPackage rec {
   pname = "python-jsonrpc-server";
   version = "0.3.4";
 
+  # tests fail >=3.8
+  disabled = pythonAtLeast "3.8";
+
   src = fetchFromGitHub {
     owner = "palantir";
     repo = "python-jsonrpc-server";
diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index ebbe4d97952b..f294e9169bb5 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, isPy27
+{ stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, isPy27, pythonAtLeast
 , backports_functools_lru_cache, configparser, futures, future, jedi, pluggy, python-jsonrpc-server, flake8, ujson
 , versioneer, pytest, mock, pytestcov, coverage, numpy, pandas, matplotlib, pyqt5
 , setuptools
@@ -24,6 +24,9 @@ buildPythonPackage rec {
   pname = "python-language-server";
   version = "0.31.8";
 
+  # no python-jsonrpc-server for >=3.8
+  disabled = pythonAtLeast "3.8";
+
   src = fetchFromGitHub {
     owner = "palantir";
     repo = "python-language-server";
@@ -31,10 +34,6 @@ buildPythonPackage rec {
     sha256 = "1h0w7x7d9g3z7vmxn5w7qxdkjya3sl0xfnklfaaaj8dkb5mjldpi";
   };
 
-  # postPatch = ''
-  #   substituteInPlace setup.py --replace "jedi>=0.14.1,<0.16" "jedi>=0.14.1"
-  # '';
-
   # The tests require all the providers, disable otherwise.
   doCheck = providers == ["*"];
 
diff --git a/pkgs/development/python-modules/spyder-kernels/0.5.nix b/pkgs/development/python-modules/spyder-kernels/0.5.nix
new file mode 100644
index 000000000000..cfbb9d356cbc
--- /dev/null
+++ b/pkgs/development/python-modules/spyder-kernels/0.5.nix
@@ -0,0 +1,30 @@
+{ stdenv, buildPythonPackage, fetchPypi, cloudpickle, ipykernel, wurlitzer,
+  jupyter_client, pyzmq }:
+
+buildPythonPackage rec {
+  pname = "spyder-kernels";
+  version = "0.5.2";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "01354b7fa180a87212cc005553b31a7300159b108d36828e301d3782291323f7";
+  };
+
+  propagatedBuildInputs = [
+    cloudpickle
+    ipykernel
+    wurlitzer
+    jupyter_client
+    pyzmq
+  ];
+
+  # No tests
+  doCheck = false;
+
+  meta = with stdenv.lib; {
+    description = "Jupyter kernels for Spyder's console";
+    homepage = "https://github.com/spyder-ide/spyder-kernels";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marcus7070 gebner ];
+  };
+}
diff --git a/pkgs/development/python-modules/spyder-kernels/spyder-kernels_0_5_2.nix b/pkgs/development/python-modules/spyder-kernels/spyder-kernels_0_5_2.nix
deleted file mode 100644
index cfbb9d356cbc..000000000000
--- a/pkgs/development/python-modules/spyder-kernels/spyder-kernels_0_5_2.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, cloudpickle, ipykernel, wurlitzer,
-  jupyter_client, pyzmq }:
-
-buildPythonPackage rec {
-  pname = "spyder-kernels";
-  version = "0.5.2";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "01354b7fa180a87212cc005553b31a7300159b108d36828e301d3782291323f7";
-  };
-
-  propagatedBuildInputs = [
-    cloudpickle
-    ipykernel
-    wurlitzer
-    jupyter_client
-    pyzmq
-  ];
-
-  # No tests
-  doCheck = false;
-
-  meta = with stdenv.lib; {
-    description = "Jupyter kernels for Spyder's console";
-    homepage = "https://github.com/spyder-ide/spyder-kernels";
-    license = licenses.mit;
-    maintainers = with maintainers; [ marcus7070 gebner ];
-  };
-}
diff --git a/pkgs/development/python-modules/spyder/3.nix b/pkgs/development/python-modules/spyder/3.nix
new file mode 100644
index 000000000000..992213fde47a
--- /dev/null
+++ b/pkgs/development/python-modules/spyder/3.nix
@@ -0,0 +1,70 @@
+{ stdenv, buildPythonPackage, fetchPypi, makeDesktopItem, jedi, pycodestyle,
+  psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
+  qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
+  spyder-kernels_0_5, qtpy, pyzmq, chardet
+, pyqtwebengine
+}:
+
+buildPythonPackage rec {
+  pname = "spyder";
+  version = "3.3.4";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1fa5yhw0sjk5qydydp76scyxd8lvyciknq0vajnq0mxhhvfig3ra";
+  };
+
+  nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
+
+  propagatedBuildInputs = [
+    jedi pycodestyle psutil pyflakes rope numpy scipy matplotlib pylint keyring
+    numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels_0_5
+    pygments qtpy pyzmq chardet pyqtwebengine
+  ];
+
+  # There is no test for spyder
+  doCheck = false;
+
+  desktopItem = makeDesktopItem {
+    name = "Spyder";
+    exec = "spyder";
+    icon = "spyder";
+    comment = "Scientific Python Development Environment";
+    desktopName = "Spyder";
+    genericName = "Python IDE";
+    categories = "Application;Development;Editor;IDE;";
+  };
+
+  postPatch = ''
+    # remove dependency on pyqtwebengine
+    # this is still part of the pyqt 5.11 version we have in nixpkgs
+    sed -i /pyqtwebengine/d setup.py
+    substituteInPlace setup.py --replace "pyqt5<5.13" "pyqt5"
+  '';
+
+  # Create desktop item
+  postInstall = ''
+    mkdir -p $out/share/icons
+    cp spyder/images/spyder.svg $out/share/icons
+    cp -r $desktopItem/share/applications/ $out/share
+  '';
+
+  dontWrapQtApps = true;
+
+  preFixup = ''
+    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Scientific python development environment";
+    longDescription = ''
+      Spyder (previously known as Pydee) is a powerful interactive development
+      environment for the Python language with advanced editing, interactive
+      testing, debugging and introspection features.
+    '';
+    homepage = "https://github.com/spyder-ide/spyder/";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ marcus7070 gebner ];
+  };
+}
diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 800a4f12b576..0d235a164817 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -1,5 +1,5 @@
 { stdenv, buildPythonPackage, fetchPypi, makeDesktopItem, jedi, pycodestyle,
-  psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
+  psutil, pyflakes, rope, numpy, pylint, keyring, numpydoc,
   qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
   spyder-kernels, qtpy, pyzmq, chardet, pyxdg, intervaltree, qdarkstyle,
   watchdog, python-language-server, pympler, diff-match-patch, atomicwrites
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
 
   propagatedBuildInputs = [
-    jedi pycodestyle psutil pyflakes rope numpy scipy matplotlib pylint keyring
+    jedi pycodestyle psutil pyflakes rope numpy pylint keyring
     numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels
     pygments qtpy pyzmq chardet pyqtwebengine pyxdg intervaltree qdarkstyle watchdog
     python-language-server pympler diff-match-patch atomicwrites
diff --git a/pkgs/development/python-modules/spyder/spyder_3_3_4.nix b/pkgs/development/python-modules/spyder/spyder_3_3_4.nix
deleted file mode 100644
index 8f75e26fe977..000000000000
--- a/pkgs/development/python-modules/spyder/spyder_3_3_4.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{ stdenv, buildPythonPackage, fetchPypi, makeDesktopItem, jedi, pycodestyle,
-  psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
-  qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
-  spyder-kernels_0_5_2, qtpy, pyzmq, chardet
-, pyqtwebengine
-}:
-
-buildPythonPackage rec {
-  pname = "spyder";
-  version = "3.3.4";
-
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "1fa5yhw0sjk5qydydp76scyxd8lvyciknq0vajnq0mxhhvfig3ra";
-  };
-
-  nativeBuildInputs = [ pyqtwebengine.wrapQtAppsHook ];
-
-  propagatedBuildInputs = [
-    jedi pycodestyle psutil pyflakes rope numpy scipy matplotlib pylint keyring
-    numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels_0_5_2
-    pygments qtpy pyzmq chardet pyqtwebengine
-  ];
-
-  # There is no test for spyder
-  doCheck = false;
-
-  desktopItem = makeDesktopItem {
-    name = "Spyder";
-    exec = "spyder";
-    icon = "spyder";
-    comment = "Scientific Python Development Environment";
-    desktopName = "Spyder";
-    genericName = "Python IDE";
-    categories = "Application;Development;Editor;IDE;";
-  };
-
-  postPatch = ''
-    # remove dependency on pyqtwebengine
-    # this is still part of the pyqt 5.11 version we have in nixpkgs
-    sed -i /pyqtwebengine/d setup.py
-    substituteInPlace setup.py --replace "pyqt5<5.13" "pyqt5"
-  '';
-
-  # Create desktop item
-  postInstall = ''
-    mkdir -p $out/share/icons
-    cp spyder/images/spyder.svg $out/share/icons
-    cp -r $desktopItem/share/applications/ $out/share
-  '';
-
-  dontWrapQtApps = true;
-
-  preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Scientific python development environment";
-    longDescription = ''
-      Spyder (previously known as Pydee) is a powerful interactive development
-      environment for the Python language with advanced editing, interactive
-      testing, debugging and introspection features.
-    '';
-    homepage = "https://github.com/spyder-ide/spyder/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-    maintainers = with maintainers; [ marcus7070 gebner ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3ab3f3ef90b2..9853f0bc7d7f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1458,9 +1458,9 @@ in {
   sniffio = callPackage ../development/python-modules/sniffio { };
 
   spyder-kernels = callPackage ../development/python-modules/spyder-kernels {};
-  spyder-kernels_0_5_2 = callPackage ../development/python-modules/spyder-kernels/spyder-kernels_0_5_2.nix {};
+  spyder-kernels_0_5 = callPackage ../development/python-modules/spyder-kernels/0.5.nix {};
   spyder = callPackage ../development/python-modules/spyder {};
-  spyder_3_3_4 = callPackage ../development/python-modules/spyder/spyder_3_3_4.nix {};
+  spyder_3 = callPackage ../development/python-modules/spyder/3.nix {};
 
   tenacity = callPackage ../development/python-modules/tenacity { };
 
