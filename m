From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python-language-server whinging about jedi, pandas and numpy in tests
Date: Fri, 14 Feb 2020 03:17:17 +0000
Message-ID: <80084.patch.dcebccfc741f@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/dcebccfc741f91a2d1de74dc65c66e379084bec1
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/helpdev/default.nix        | 26 +++++++++++++++++++
 .../python-modules/qdarkstyle/default.nix     |  4 +--
 .../python-modules/spyder/default.nix         |  5 ++--
 3 files changed, 31 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/helpdev/default.nix

diff --git a/pkgs/development/python-modules/helpdev/default.nix b/pkgs/development/python-modules/helpdev/default.nix
new file mode 100644
index 000000000000..2c6ad65af62b
--- /dev/null
+++ b/pkgs/development/python-modules/helpdev/default.nix
@@ -0,0 +1,26 @@
+{ 
+  lib
+  , fetchPypi
+  , buildPythonPackage
+  , psutil
+  , importlib-metadata
+}:
+
+buildPythonPackage rec {
+  pname = "helpdev";
+  version = "0.6.10";
+
+  src = fetchPypi {
+    inherit version pname;
+    sha256 = "0kmlsx902y4rm0kx432kdka6g7hkddjwl8h2cw4nhl5pb12d4qcy";
+  };
+
+  propagatedBuildInputs = [ psutil importlib-metadata ];
+
+  meta = with lib; {
+    description = "Extracts information about the Python environment easily";
+    homepage = "https://gitlab.com/dpizetta/helpdev";
+    license = licenses.mit;
+    maintainers = with maintainers; [ marcus7070 ];
+  };
+}
diff --git a/pkgs/development/python-modules/qdarkstyle/default.nix b/pkgs/development/python-modules/qdarkstyle/default.nix
index 92727f923042..7a48593a7861 100644
--- a/pkgs/development/python-modules/qdarkstyle/default.nix
+++ b/pkgs/development/python-modules/qdarkstyle/default.nix
@@ -18,8 +18,8 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ helpdev qtpy ];
 
-  # No tests available
-  # doCheck = false;
+  # Checks fail due to Qt
+  doCheck = false;
 
   meta = with lib; {
     description = "A dark stylesheet for Python and Qt applications";
diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index c1cbc42b6c2f..29ef807afc06 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -1,7 +1,8 @@
 { stdenv, buildPythonPackage, fetchPypi, makeDesktopItem, jedi, pycodestyle,
   psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
   qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
-  spyder-kernels, qtpy, pyzmq, chardet, pyxdg, intervaltree
+  spyder-kernels, qtpy, pyzmq, chardet, pyxdg, intervaltree, qdarkstyle,
+  watchdog
 , pyqtwebengine
 }:
 
@@ -19,7 +20,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     jedi pycodestyle psutil pyflakes rope numpy scipy matplotlib pylint keyring
     numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels
-    pygments qtpy pyzmq chardet pyqtwebengine pyxdg intervaltree
+    pygments qtpy pyzmq chardet pyqtwebengine pyxdg intervaltree qdarkstyle watchdog
   ];
 
   # There is no test for spyder
