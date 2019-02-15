From: "Tom McLaughlin" <pyro777@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Switch from blanket disabling manylinux1 support to selectively enabling
Date: Fri, 15 Feb 2019 09:37:12 +0000
Message-ID: <55812.patch.f7e2bb51ef62@nixpkgs.nixlore.dev>
In-Reply-To: <55812@nixpkgs.nixlore.dev>
References: <55812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55812/commits/f7e2bb51ef624c9c31fd528ef39187ea6aeaa3a4
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/cpython/2.7/default.nix    |  3 ---
 .../interpreters/python/cpython/default.nix        |  3 ---
 pkgs/development/interpreters/python/default.nix   |  6 +++++-
 .../interpreters/python/pypy/default.nix           |  3 ---
 pkgs/development/interpreters/python/wrapper.nix   | 14 +++++++++++---
 5 files changed, 16 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 249c4ac9cf79..63cb81aaa5b6 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -241,9 +241,6 @@ in with passthru; stdenv.mkDerivation ({
         ln -s $out/lib/${libPrefix}/pdb.py $out/bin/pdb${sourceVersion.major}.${sourceVersion.minor}
         ln -s $out/share/man/man1/{python2.7.1.gz,python.1.gz}
 
-        # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-        echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
-
         rm "$out"/lib/python*/plat-*/regen # refers to glibc.dev
 
         # Determinism: Windows installers were not deterministic.
diff --git a/pkgs/development/interpreters/python/cpython/default.nix b/pkgs/development/interpreters/python/cpython/default.nix
index ed6c8c9893b4..271a819924c6 100644
--- a/pkgs/development/interpreters/python/cpython/default.nix
+++ b/pkgs/development/interpreters/python/cpython/default.nix
@@ -187,9 +187,6 @@ in with passthru; stdenv.mkDerivation {
 
     ln -s "$out/include/${executable}m" "$out/include/${executable}"
 
-    # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-    echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
-
     # Determinism: Windows installers were not deterministic.
     # We're also not interested in building Windows installers.
     find "$out" -name 'wininst*.exe' | xargs -r rm -f
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index f1461d784be0..2f1b223e4bb2 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -32,7 +32,11 @@ with pkgs;
         isPy3k = isPy3;
         isPyPy = interpreter == "pypy";
 
-        buildEnv = callPackage ./wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
+        buildEnv = callPackage ./wrapper.nix {
+          python = self;
+          inherit libPrefix;
+          inherit (pythonPackages) requiredPythonModules toPythonModule;
+        };
         withPackages = import ./with-packages.nix { inherit buildEnv pythonPackages;};
         pkgs = pythonPackages;
         interpreter = "${self}/bin/${executable}";
diff --git a/pkgs/development/interpreters/python/pypy/default.nix b/pkgs/development/interpreters/python/pypy/default.nix
index 193f134e5c6c..5fb3654d94d9 100644
--- a/pkgs/development/interpreters/python/pypy/default.nix
+++ b/pkgs/development/interpreters/python/pypy/default.nix
@@ -130,9 +130,6 @@ in with passthru; stdenv.mkDerivation rec {
 
     # verify cffi modules
     $out/bin/${executable} -c ${if isPy3k then "'import tkinter;import sqlite3;import curses;import lzma'" else "'import Tkinter;import sqlite3;import curses'"}
-
-    # Python on Nix is not manylinux1 compatible. https://github.com/NixOS/nixpkgs/issues/18484
-    echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
   '';
 
   inherit passthru;
diff --git a/pkgs/development/interpreters/python/wrapper.nix b/pkgs/development/interpreters/python/wrapper.nix
index 27d01e4e1f51..aedfedbaf755 100644
--- a/pkgs/development/interpreters/python/wrapper.nix
+++ b/pkgs/development/interpreters/python/wrapper.nix
@@ -1,17 +1,25 @@
-{ stdenv, python, buildEnv, makeWrapper
+{ stdenv, python, buildEnv, makeWrapper, runCommand
 , extraLibs ? []
 , extraOutputsToInstall ? []
 , postBuild ? ""
 , ignoreCollisions ? false
 , requiredPythonModules
+, toPythonModule
 # Wrap executables with the given argument.
 , makeWrapperArgs ? []
+, manylinux1 ? false
+, libPrefix
 , }:
 
 # Create a python executable that knows about additional packages.
 let
   env = let
-    paths = requiredPythonModules (extraLibs ++ [ python ] ) ;
+    disableManyLinuxModule = toPythonModule (runCommand "_manylinux.py" {} ''
+      mkdir -p $out/lib/${libPrefix}
+      echo "manylinux1_compatible=False" >> $out/lib/${libPrefix}/_manylinux.py
+    '');
+    controlManyLinux = stdenv.lib.optionals (!manylinux1) [disableManyLinuxModule];
+    paths = requiredPythonModules (extraLibs ++ [ python ] ++ controlManyLinux ) ;
   in buildEnv {
     name = "${python.name}-env";
 
@@ -57,7 +65,7 @@ let
           echo >&2 ""
           exit 1
         '';
-    };
+      };
     };
   };
 in env
