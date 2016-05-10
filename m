From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.wxPython: use buildPythonPackage
Date: Tue, 10 May 2016 16:08:58 +0000
Message-ID: <15362.patch.bfc819a974de@nixpkgs.nixlore.dev>
In-Reply-To: <15362@nixpkgs.nixlore.dev>
References: <15362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15362/commits/bfc819a974de2750053f6a9e98aa94fd33597fc5
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/wxPython/2.8.nix           | 38 +++++++++++++++++--
 .../python-modules/wxPython/3.0.nix           | 35 +++++++++++++++--
 .../python-modules/wxPython/generic.nix       | 31 ---------------
 pkgs/top-level/python-packages.nix            |  6 +--
 4 files changed, 67 insertions(+), 43 deletions(-)
 delete mode 100644 pkgs/development/python-modules/wxPython/generic.nix

diff --git a/pkgs/development/python-modules/wxPython/2.8.nix b/pkgs/development/python-modules/wxPython/2.8.nix
index f0a452424158..749e8b605cbe 100644
--- a/pkgs/development/python-modules/wxPython/2.8.nix
+++ b/pkgs/development/python-modules/wxPython/2.8.nix
@@ -1,6 +1,36 @@
-{ callPackage, ... } @ args:
+{ lib, buildPythonPackage, fetchurl, pkgconfig, isPy3k, isPyPy, wxGTK, openglSupport ? true, pyopengl
+, libX11, ...
+}:
 
-callPackage ./generic.nix (args // rec {
+assert wxGTK.unicode;
+
+buildPythonPackage rec {
+  name = "wxPython-${version}";
   version = "2.8.12.1";
-  sha256 = "1l1w4i113csv3bd5r8ybyj0qpxdq83lj6jrc5p7cc10mkwyiagqz";
-})
+
+  disabled = isPy3k || isPyPy;
+  doCheck = false;
+
+  src = fetchurl {
+    url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
+    sha256 = "1l1w4i113csv3bd5r8ybyj0qpxdq83lj6jrc5p7cc10mkwyiagqz";
+  };
+
+  buildInputs = [ pkgconfig wxGTK (wxGTK.gtk) libX11 ]  ++ lib.optional openglSupport pyopengl;
+
+  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
+
+  WXPORT="gtk2";
+  NO_HEADERS=1;
+  BUILD_GLCANVAS=openglSupport;
+  UNICODE=1;
+
+  passthru = { inherit wxGTK openglSupport; };
+
+  # setup.py is in the folder `wxPython`.
+  # A required directory is apparently not being created so we do so manually.
+  preBuild = ''
+    pushd wxPython
+    mkdir -p build-gtk2.unicode/bdist.linux-x86_64/wheel
+  '';
+}
diff --git a/pkgs/development/python-modules/wxPython/3.0.nix b/pkgs/development/python-modules/wxPython/3.0.nix
index 6892d7e87298..3fb32134aacb 100644
--- a/pkgs/development/python-modules/wxPython/3.0.nix
+++ b/pkgs/development/python-modules/wxPython/3.0.nix
@@ -1,9 +1,36 @@
-{ callPackage, ... } @ args:
+{ lib, buildPythonPackage, fetchurl, pkgconfig, isPy3k, isPyPy, wxGTK, openglSupport ? true, pyopengl
+, libX11, ...
+}:
 
-callPackage ./generic.nix (args // rec {
+assert wxGTK.unicode;
 
+buildPythonPackage rec {
+  name = "wxPython-${version}";
   version = "3.0.2.0";
 
-  sha256 = "0qfzx3sqx4mwxv99sfybhsij4b5pc03ricl73h4vhkzazgjjjhfm";
+  disabled = isPy3k || isPyPy;
+  doCheck = false;
 
-})
+  src = fetchurl {
+    url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
+    sha256 = "0qfzx3sqx4mwxv99sfybhsij4b5pc03ricl73h4vhkzazgjjjhfm";
+  };
+
+  buildInputs = [ pkgconfig wxGTK (wxGTK.gtk) libX11 ]  ++ lib.optional openglSupport pyopengl;
+
+  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
+
+  WXPORT="gtk2";
+  NO_HEADERS=1;
+  BUILD_GLCANVAS=openglSupport;
+  UNICODE=1;
+
+  passthru = { inherit wxGTK openglSupport; };
+
+  # setup.py is in the folder `wxPython`.
+  # A required directory is apparently not being created so we do so manually.
+  preBuild = ''
+    pushd wxPython
+    mkdir -p build/bdist.linux-x86_64/wheel/wx-3.0-gtk2
+  '';
+}
diff --git a/pkgs/development/python-modules/wxPython/generic.nix b/pkgs/development/python-modules/wxPython/generic.nix
deleted file mode 100644
index 16c7c1263187..000000000000
--- a/pkgs/development/python-modules/wxPython/generic.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{ stdenv, fetchurl, pkgconfig, python, isPy3k, isPyPy, wxGTK, openglSupport ? true, pyopengl
-, version, sha256, wrapPython, setuptools, libX11, ...
-}:
-
-assert wxGTK.unicode;
-
-stdenv.mkDerivation rec {
-  name = "wxPython-${version}";
-  inherit version;
-
-  disabled = isPy3k || isPyPy;
-  doCheck = false;
-
-  src = fetchurl {
-    url = "mirror://sourceforge/wxpython/wxPython-src-${version}.tar.bz2";
-    inherit sha256;
-  };
-
-  pythonPath = [ python setuptools ];
-  buildInputs = [ python setuptools pkgconfig wxGTK (wxGTK.gtk) wrapPython libX11 ]  ++ stdenv.lib.optional openglSupport pyopengl;
-  preConfigure = "cd wxPython";
-
-  NIX_LDFLAGS = "-lX11 -lgdk-x11-2.0";
-
-  installPhase = ''
-    ${python.interpreter} setup.py install WXPORT=gtk2 NO_HEADERS=1 BUILD_GLCANVAS=${if openglSupport then "1" else "0"} UNICODE=1 --prefix=$out
-    wrapPythonPrograms
-  '';
-
-  passthru = { inherit wxGTK openglSupport; };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe97b927b8d7..d6ae81338858 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22797,13 +22797,11 @@ in modules // {
 
   wxPython = self.wxPython28;
 
-  wxPython28 = import ../development/python-modules/wxPython/2.8.nix {
-    inherit callPackage;
+  wxPython28 = callPackage ../development/python-modules/wxPython/2.8.nix {
     wxGTK = pkgs.wxGTK28;
   };
 
-  wxPython30 = import ../development/python-modules/wxPython/3.0.nix {
-    inherit callPackage;
+  wxPython30 = callPackage ../development/python-modules/wxPython/3.0.nix {
     wxGTK = pkgs.wxGTK30;
   };
 
