From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Use single cython source for python2 and python3, just give 2 variables
Date: Fri, 21 Feb 2014 13:46:02 +0000
Message-ID: <1803.patch.048d4ac0318c@nixpkgs.nixlore.dev>
In-Reply-To: <1803@nixpkgs.nixlore.dev>
References: <1803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1803/commits/048d4ac0318c2338534e3bc747dc4372bbc5ac31
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cython/2/default.nix         | 21 -------------------
 .../interpreters/cython/3/default.nix         | 21 -------------------
 .../interpreters/cython/default.nix           | 21 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 ++++--
 4 files changed, 25 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/development/interpreters/cython/2/default.nix
 delete mode 100644 pkgs/development/interpreters/cython/3/default.nix
 create mode 100644 pkgs/development/interpreters/cython/default.nix

diff --git a/pkgs/development/interpreters/cython/2/default.nix b/pkgs/development/interpreters/cython/2/default.nix
deleted file mode 100644
index 5b3cfd588c9f..000000000000
--- a/pkgs/development/interpreters/cython/2/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchurl, python, pkgconfig }:
-
-stdenv.mkDerivation {
-  name = "cython-0.20";
-
-  src = fetchurl {
-    url = http://www.cython.org/release/Cython-0.20.tar.gz;
-    sha256 = "1a3m7zhw8mdyr95fwx7n1scrz82drr433i99dzm1n9dxi0cx2qah";
-  };
-
-  buildPhase = "python setup.py build --build-base $out";
-
-  installPhase = "python setup.py install --prefix=$out";
-
-  buildInputs = [ python pkgconfig ];
-
-  meta = {
-    description = "An interpreter to help writing C extensions for Python 2";
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/interpreters/cython/3/default.nix b/pkgs/development/interpreters/cython/3/default.nix
deleted file mode 100644
index d977ea87b3e1..000000000000
--- a/pkgs/development/interpreters/cython/3/default.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{ stdenv, fetchurl, python3, pkgconfig }:
-
-stdenv.mkDerivation {
-  name = "cython3-0.20";
-
-  src = fetchurl {
-    url = http://www.cython.org/release/Cython-0.20.tar.gz;
-    sha256 = "1a3m7zhw8mdyr95fwx7n1scrz82drr433i99dzm1n9dxi0cx2qah";
-  };
-
-  buildPhase = "python3 setup.py build --build-base $out";
-
-  installPhase = "python3 setup.py install --prefix=$out";
-
-  buildInputs = [ python3 pkgconfig ];
-
-  meta = {
-    description = "An interpreter to help writing C extensions for Python3";
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/development/interpreters/cython/default.nix b/pkgs/development/interpreters/cython/default.nix
new file mode 100644
index 000000000000..4b009de9ed29
--- /dev/null
+++ b/pkgs/development/interpreters/cython/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, python, pkgconfig }:
+
+stdenv.mkDerivation {
+  name = "cython-0.20";
+
+  src = fetchurl {
+    url = http://www.cython.org/release/Cython-0.20.tar.gz;
+    sha256 = "1a3m7zhw8mdyr95fwx7n1scrz82drr433i99dzm1n9dxi0cx2qah";
+  };
+
+  buildPhase = "${python.executable} setup.py build --build-base $out";
+
+  installPhase = "${python.executable} setup.py install --prefix=$out";
+
+  buildInputs = [ python pkgconfig ];
+
+  meta = {
+    description = "An interpreter to help writing C extensions for Python 2";
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 746d475b7a68..079a9237eab9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2360,8 +2360,10 @@ let
 
   cmucl_binary = callPackage ../development/compilers/cmucl/binary.nix { };
 
-  cython = callPackage ../development/interpreters/cython/2 { };
-  cython3 = callPackage ../development/interpreters/cython/3 { };
+  cython = callPackage ../development/interpreters/cython { };
+  cython3 = callPackage ../development/interpreters/cython {
+    python = python3;
+  };
 
   dylan = callPackage ../development/compilers/gwydion-dylan {
     dylan = callPackage ../development/compilers/gwydion-dylan/binary.nix {  };
