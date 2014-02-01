From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add cython3 (python 3), move cython (python 2) to subfolder
Date: Sat, 01 Feb 2014 07:49:24 +0000
Message-ID: <1657.patch.cc768b0d545f@nixpkgs.nixlore.dev>
In-Reply-To: <1657@nixpkgs.nixlore.dev>
References: <1657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1657/commits/cc768b0d545fc5cb79dc74ca56edbb95b02eb0b3
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/cython/2/default.nix         | 21 +++++++++++++++++++
 .../interpreters/cython/3/default.nix         | 21 +++++++++++++++++++
 .../interpreters/cython/default.nix           | 21 -------------------
 pkgs/top-level/all-packages.nix               |  3 ++-
 4 files changed, 44 insertions(+), 22 deletions(-)
 create mode 100644 pkgs/development/interpreters/cython/2/default.nix
 create mode 100644 pkgs/development/interpreters/cython/3/default.nix
 delete mode 100644 pkgs/development/interpreters/cython/default.nix

diff --git a/pkgs/development/interpreters/cython/2/default.nix b/pkgs/development/interpreters/cython/2/default.nix
new file mode 100644
index 000000000000..5b3cfd588c9f
--- /dev/null
+++ b/pkgs/development/interpreters/cython/2/default.nix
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
+  buildPhase = "python setup.py build --build-base $out";
+
+  installPhase = "python setup.py install --prefix=$out";
+
+  buildInputs = [ python pkgconfig ];
+
+  meta = {
+    description = "An interpreter to help writing C extensions for Python 2";
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/interpreters/cython/3/default.nix b/pkgs/development/interpreters/cython/3/default.nix
new file mode 100644
index 000000000000..d977ea87b3e1
--- /dev/null
+++ b/pkgs/development/interpreters/cython/3/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, fetchurl, python3, pkgconfig }:
+
+stdenv.mkDerivation {
+  name = "cython3-0.20";
+
+  src = fetchurl {
+    url = http://www.cython.org/release/Cython-0.20.tar.gz;
+    sha256 = "1a3m7zhw8mdyr95fwx7n1scrz82drr433i99dzm1n9dxi0cx2qah";
+  };
+
+  buildPhase = "python3 setup.py build --build-base $out";
+
+  installPhase = "python3 setup.py install --prefix=$out";
+
+  buildInputs = [ python3 pkgconfig ];
+
+  meta = {
+    description = "An interpreter to help writing C extensions for Python3";
+    platforms = stdenv.lib.platforms.all;
+  };
+}
diff --git a/pkgs/development/interpreters/cython/default.nix b/pkgs/development/interpreters/cython/default.nix
deleted file mode 100644
index 83e5be6e2552..000000000000
--- a/pkgs/development/interpreters/cython/default.nix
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
-    description = "An interpreter to help writing C extensions for Python";
-    platforms = stdenv.lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9ec3270b09de..d9d05fbafb51 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2343,7 +2343,8 @@ let
 
   cmucl_binary = callPackage ../development/compilers/cmucl/binary.nix { };
 
-  cython = callPackage ../development/interpreters/cython { };
+  cython = callPackage ../development/interpreters/cython/2 { };
+  cython3 = callPackage ../development/interpreters/cython/3 { };
 
   dylan = callPackage ../development/compilers/gwydion-dylan {
     dylan = callPackage ../development/compilers/gwydion-dylan/binary.nix {  };
