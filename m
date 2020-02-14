From: "Marcus Boyd" <mwb@geosol.com.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] pls and spyder now build
Date: Fri, 14 Feb 2020 03:17:19 +0000
Message-ID: <80084.patch.fc98de456d37@nixpkgs.nixlore.dev>
In-Reply-To: <80084@nixpkgs.nixlore.dev>
References: <80084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80084/commits/fc98de456d37019a1f8a769e45036d6bf261230c
X-GitHub-Login: marcus7070
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jedi/default.nix      |  4 ++--
 .../python-modules/python-language-server/default.nix | 11 ++++++-----
 pkgs/development/python-modules/spyder/default.nix    |  3 ++-
 3 files changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/jedi/default.nix b/pkgs/development/python-modules/jedi/default.nix
index 0c7f84898bfb..9acea20223e7 100644
--- a/pkgs/development/python-modules/jedi/default.nix
+++ b/pkgs/development/python-modules/jedi/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "jedi";
-  version = "0.16.0";
+  version = "0.15.2";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "1mb5kmrk9bkc3kwzx02j62cdan1jqd92q1z7h7wi9d30jg5p3j6m";
+    sha256 = "01zqasl690x1i6dq4mvh13pz0cw8i276xsivsrnn00x90iqm42g9";
   };
 
   # postPatch = ''
diff --git a/pkgs/development/python-modules/python-language-server/default.nix b/pkgs/development/python-modules/python-language-server/default.nix
index f4da53bc6bca..ebbe4d97952b 100644
--- a/pkgs/development/python-modules/python-language-server/default.nix
+++ b/pkgs/development/python-modules/python-language-server/default.nix
@@ -1,6 +1,7 @@
 { stdenv, buildPythonPackage, fetchFromGitHub, pythonOlder, isPy27
 , backports_functools_lru_cache, configparser, futures, future, jedi, pluggy, python-jsonrpc-server, flake8, ujson
-, pytest, mock, pytestcov, coverage, setuptools
+, versioneer, pytest, mock, pytestcov, coverage, numpy, pandas, matplotlib, pyqt5
+, setuptools
 , # Allow building a limited set of providers, e.g. ["pycodestyle"].
   providers ? ["*"]
   # The following packages are optional and
@@ -30,15 +31,15 @@ buildPythonPackage rec {
     sha256 = "1h0w7x7d9g3z7vmxn5w7qxdkjya3sl0xfnklfaaaj8dkb5mjldpi";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py --replace "jedi>=0.14.1,<0.16" "jedi>=0.14.1"
-  '';
+  # postPatch = ''
+  #   substituteInPlace setup.py --replace "jedi>=0.14.1,<0.16" "jedi>=0.14.1"
+  # '';
 
   # The tests require all the providers, disable otherwise.
   doCheck = providers == ["*"];
 
   checkInputs = [
-    pytest mock pytestcov coverage
+    versioneer pytest mock pytestcov coverage numpy pandas matplotlib pyqt5
     # rope is technically a dependency, but we don't add it by default since we
     # already have jedi, which is the preferred option
     rope
diff --git a/pkgs/development/python-modules/spyder/default.nix b/pkgs/development/python-modules/spyder/default.nix
index 29ef807afc06..800a4f12b576 100644
--- a/pkgs/development/python-modules/spyder/default.nix
+++ b/pkgs/development/python-modules/spyder/default.nix
@@ -2,7 +2,7 @@
   psutil, pyflakes, rope, numpy, scipy, matplotlib, pylint, keyring, numpydoc,
   qtconsole, qtawesome, nbconvert, mccabe, pyopengl, cloudpickle, pygments,
   spyder-kernels, qtpy, pyzmq, chardet, pyxdg, intervaltree, qdarkstyle,
-  watchdog
+  watchdog, python-language-server, pympler, diff-match-patch, atomicwrites
 , pyqtwebengine
 }:
 
@@ -21,6 +21,7 @@ buildPythonPackage rec {
     jedi pycodestyle psutil pyflakes rope numpy scipy matplotlib pylint keyring
     numpydoc qtconsole qtawesome nbconvert mccabe pyopengl cloudpickle spyder-kernels
     pygments qtpy pyzmq chardet pyqtwebengine pyxdg intervaltree qdarkstyle watchdog
+    python-language-server pympler diff-match-patch atomicwrites
   ];
 
   # There is no test for spyder
