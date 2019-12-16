From: "Tobias Pflug" <tobias.pflug@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Write _manylinux.py with dynamic manylinux support
Date: Mon, 16 Dec 2019 12:31:14 +0000
Message-ID: <75757.patch.5a1c9367de01@nixpkgs.nixlore.dev>
In-Reply-To: <75757@nixpkgs.nixlore.dev>
References: <75757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75757/commits/5a1c9367de01f19dd8432e465ff7d0f7c8b10958
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds a _manylinux.py file to the python interpreters which doesn't
simply enable or disable the support for manylinux but instead checks
the presence and value of the environment variable NIX_PYTHON_MANYLINUX.
Depending on the value (1/2010/2014) it sets manylinux1_compatible,
manylinux2010_compatible or manylinux2010_compatible.
---
 .../interpreters/python/cpython/2.7/default.nix   | 13 ++++++++++---
 .../interpreters/python/cpython/default.nix       | 15 +++++++++++----
 .../interpreters/python/pypy/default.nix          | 14 +++++++++++---
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index de980f1ca687..734d414a56cb 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -9,6 +9,7 @@
 , readline
 , sqlite
 , tcl ? null, tk ? null, tix ? null, xlibsWrapper ? null, libX11 ? null, x11Support ? false
+, writeText
 , zlib
 , self
 , CF, configd, coreutils
@@ -216,7 +217,14 @@ in with passthru; stdenv.mkDerivation ({
           substituteInPlace "Lib/lib-tk/Tix.py" --replace "os.environ.get('TIX_LIBRARY')" "os.environ.get('TIX_LIBRARY') or '${tix}/lib'"
     '';
 
-    postInstall =
+    postInstall = let
+      manyLinux = writeText "_manylinux.py" ''
+        import os
+        manylinux1_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '1'
+        manylinux2010_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2010'
+        manylinux2014_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2014'
+     '';
+    in
       ''
         # needed for some packages, especially packages that backport
         # functionality to 2.x from 3.x
@@ -234,8 +242,7 @@ in with passthru; stdenv.mkDerivation ({
         ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb${sourceVersion.major}.${sourceVersion.minor}
         ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
 
-        # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-        echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
+        ln -s ${manyLinux} $out/lib/${libPrefix}/_manylinux.py
 
         rm "$out"/lib/python*/plat-*/regen # refers to glibc.dev
 
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index 43d2d159e36a..93701867b0fa 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -28,6 +28,7 @@
 , stripTkinter ? false
 , rebuildBytecode ? true
 , stripBytecode ? false
+, writeText
 }:
 
 assert x11Support -> tcl != null
@@ -191,7 +192,15 @@ in with passthru; stdenv.mkDerivation {
 
   setupHook = python-setup-hook sitePackages;
 
-  postInstall = ''
+  postInstall = let
+      manyLinux = writeText "_manylinux.py" ''
+        import os
+        manylinux1_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '1'
+        manylinux2010_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2010'
+        manylinux2014_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2014'
+     '';
+  in
+    ''
     # needed for some packages, especially packages that backport functionality
     # to 2.x from 3.x
     for item in $out/lib/${libPrefix}/test/*; do
@@ -207,9 +216,7 @@ in with passthru; stdenv.mkDerivation {
     touch $out/lib/${libPrefix}/test/__init__.py
 
     ln -s "$out/include/${executable}m" "$out/include/${executable}"
-
-    # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-    echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
+    ln -s ${manyLinux} $out/lib/${libPrefix}/_manylinux.py
 
     # Determinism: Windows installers were not deterministic.
     # We're also not interested in building Windows installers.
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 8154a87f667d..f953411952be 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -9,6 +9,7 @@
 , pythonVersion
 , sha256
 , passthruFun
+, writeText
 }:
 
 assert zlibSupport -> zlib != null;
@@ -123,7 +124,15 @@ in with passthru; stdenv.mkDerivation rec {
     ${pythonForPypy.interpreter} ./pypy/test_all.py --pypy=./${executable}-c -k 'not (${concatStringsSep " or " disabledTests})' lib-python
   '';
 
-  installPhase = ''
+  installPhase = let
+    manyLinux = writeText "_manylinux.py" ''
+      import os
+      manylinux1_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '1'
+      manylinux2010_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2010'
+      manylinux2014_compatible = os.environ.get('NIX_PYTHON_MANYLINUX') == '2014'
+    '';
+  in
+    ''
     mkdir -p $out/{bin,include,lib,${executable}-c}
 
     cp -R {include,lib_pypy,lib-python,${executable}-c} $out/${executable}-c
@@ -137,8 +146,7 @@ in with passthru; stdenv.mkDerivation rec {
     # verify cffi modules
     $out/bin/${executable} -c ${if isPy3k then "'import tkinter;import sqlite3;import curses;import lzma'" else "'import Tkinter;import sqlite3;import curses'"}
 
-    # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-    echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
+    ln -s ${manyLinux} $out/lib/${libPrefix}/_manylinux.py
 
     # Include a sitecustomize.py file
     cp ${../sitecustomize.py} $out/lib/${libPrefix}/${sitePackages}/sitecustomize.py
