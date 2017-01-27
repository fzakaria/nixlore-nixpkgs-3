From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] Python: redo setuptools bootstrapping
Date: Fri, 27 Jan 2017 17:58:48 +0000
Message-ID: <22210.patch.cf9bcb8c26e2@nixpkgs.nixlore.dev>
In-Reply-To: <22210@nixpkgs.nixlore.dev>
References: <22210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22210/commits/cf9bcb8c26e26e2454f5a3dfb574536b175e4286
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-python-package-setuptools.nix       |  8 +-
 .../python/build-python-package.nix           |  4 +-
 .../python/mk-python-derivation.nix           |  7 +-
 .../bootstrapped-pip/default.nix              |  2 +-
 .../python-modules/setuptools/default.nix     | 40 ++++-----
 pkgs/top-level/python-packages.nix            | 82 ++++++++++++-------
 6 files changed, 85 insertions(+), 58 deletions(-)

diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
index a09febb492b1..da1311f9c61d 100644
--- a/pkgs/development/interpreters/python/build-python-package-setuptools.nix
+++ b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
@@ -3,12 +3,14 @@
 { lib
 , python
 , bootstrapped-pip
+, setuptools
+, wheel
 }:
 
-{
+{ buildInputs ? []
 # passed to "python setup.py build_ext"
 # https://github.com/pypa/pip/issues/881
-  setupPyBuildFlags ? []
+,  setupPyBuildFlags ? []
 # Execute before shell hook
 , preShellHook ? ""
 # Execute after shell hook
@@ -36,6 +38,8 @@ in attrs // {
     runHook postCheck
   '';
 
+  buildInputs = buildInputs ++ [ setuptools wheel ];
+
   # Python packages that are installed with setuptools
   # are typically distributed with tests.
   # With Python it's a common idiom to run the tests
diff --git a/pkgs/development/interpreters/python/build-python-package.nix b/pkgs/development/interpreters/python/build-python-package.nix
index b26bf1539cd5..7cf061657733 100644
--- a/pkgs/development/interpreters/python/build-python-package.nix
+++ b/pkgs/development/interpreters/python/build-python-package.nix
@@ -8,10 +8,12 @@
 , mkPythonDerivation
 , bootstrapped-pip
 , flit
+, setuptools
+, wheel
 }:
 
 let
-  setuptools-specific = import ./build-python-package-setuptools.nix { inherit lib python bootstrapped-pip; };
+  setuptools-specific = import ./build-python-package-setuptools.nix { inherit lib python bootstrapped-pip setuptools wheel; };
   flit-specific = import ./build-python-package-flit.nix { inherit python flit; };
   wheel-specific = import ./build-python-package-wheel.nix { };
   common = import ./build-python-package-common.nix { inherit python bootstrapped-pip; };
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 5d710fcad882..da639afc351f 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -3,9 +3,9 @@
 { lib
 , python
 , wrapPython
-, setuptools
 , unzip
 , ensureNewerSourcesHook
+, setuptools
 }:
 
 { name
@@ -67,10 +67,11 @@ python.stdenv.mkDerivation (builtins.removeAttrs attrs ["disabled"] // {
   buildInputs = [ wrapPython ] ++ buildInputs ++ pythonPath
     ++ [ (ensureNewerSourcesHook { year = "1980"; }) ]
     ++ (lib.optional (lib.hasSuffix "zip" attrs.src.name or "") unzip)
-    ++ lib.optionals doCheck checkInputs;
+    ++ lib.optionals doCheck checkInputs
+    ++ lib.optional catchConflicts setuptools; # setuptools contains pkg_resources
 
   # propagate python/setuptools to active setup-hook in nix-shell
-  propagatedBuildInputs = propagatedBuildInputs ++ [ python setuptools ];
+  propagatedBuildInputs = propagatedBuildInputs ++ [ python ];
 
   # Python packages don't have a checkPhase, only an installCheckPhase
   doCheck = false;
diff --git a/pkgs/development/python-modules/bootstrapped-pip/default.nix b/pkgs/development/python-modules/bootstrapped-pip/default.nix
index 7c992921e948..d2fb22a52527 100644
--- a/pkgs/development/python-modules/bootstrapped-pip/default.nix
+++ b/pkgs/development/python-modules/bootstrapped-pip/default.nix
@@ -25,7 +25,7 @@ in stdenv.mkDerivation rec {
   unpackPhase = ''
     mkdir -p $out/${python.sitePackages}
     unzip -d $out/${python.sitePackages} $src
-    unzip -d $out/${python.sitePackages} ${setuptools_source}
+#     unzip -d $out/${python.sitePackages} ${setuptools_source}
     unzip -d $out/${python.sitePackages} ${wheel_source}
   '' + stdenv.lib.optionalString (python.isPy26 or false) ''
     unzip -d $out/${python.sitePackages} ${argparse_source}
diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index 05b8d68dfd30..2ee5a14ab0d6 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -1,31 +1,27 @@
-{ stdenv, lib, fetchurl, python, wrapPython }:
+{ lib
+, fetchPypi
+, buildPythonPackage
+, appdirs
+, six
+, packaging
+}:
 
-stdenv.mkDerivation rec {
+buildPythonPackage rec {
   pname = "setuptools";
-  shortName = "${pname}-${version}";
-  name = "${python.libPrefix}-${shortName}";
+  version = "34.3.2";
+  name = "${pname}-${version}";
 
-  version = "30.2.0";
-
-  src = fetchurl {
-    url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${shortName}.tar.gz";
-    sha256 = "f865709919903e3399343c0b3c42f95e9aeddc41e38cfb334fb2bb5dfa384857";
+  format = "wheel";       # Wheel required for bootstrapping setuptools.
+  catchConflicts = false; # For bootstrapping
+  src = fetchPypi {
+    inherit pname version format;
+    sha256 = "6483f8412313ec787fa71379147a4605d3b1cc303c3648d02542a9160d3db72b";
   };
 
-  buildInputs = [ wrapPython ];
-  propagatedBuildInputs = [ python ];
-  doCheck = false;  # requires pytest
-  installPhase = ''
-      dst=$out/${python.sitePackages}
-      mkdir -p $dst
-      export PYTHONPATH="$dst:$PYTHONPATH"
-      ${python.interpreter} setup.py install --prefix=$out
-      wrapPythonPrograms
-  '';
-
-  pythonPath = [];
+  propagatedBuildInputs = [ appdirs six packaging ];
+  installFlags = [ "--ignore-installed" ];
 
-  meta = with stdenv.lib; {
+  meta = with lib; {
     description = "Utilities to facilitate the installation of Python packages";
     homepage = http://pypi.python.org/pypi/setuptools;
     license = with lib.licenses; [ psfl zpt20 ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2294ea8b62a4..98bcc7fb6a13 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1100,11 +1100,15 @@ in {
   };
 
   appdirs = buildPythonPackage rec {
-    name = "appdirs-1.4.0";
+    pname = "appdirs";
+    version = "1.4.3";
+    name = "${pname}-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/a/appdirs/appdirs-1.4.0.tar.gz";
-      sha256 = "8fc245efb4387a4e3e0ac8ebcc704582df7d72ff6a42a53f5600bbb18fdaadc5";
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "d8b24664561d0d34ddfaec54636d502d7cea6e29c3eaf68f3df6180863e2166e";
     };
 
     meta = {
@@ -18798,16 +18802,18 @@ in {
     version = "9.0.1";
     name = "${pname}-${version}";
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/${builtins.substring 0 1 pname}/${pname}/${name}.tar.gz";
-      sha256 = "09f243e1a7b461f654c26a725fa373211bb7ff17a9300058b205c61658ca940d";
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "690b762c0a8460c303c089d5d0be034fb15a5ea2b75bdf565f40421f542fefb0";
     };
 
     # pip detects that we already have bootstrapped_pip "installed", so we need
     # to force it a little.
     installFlags = [ "--ignore-installed" ];
 
-    buildInputs = with self; [ mock scripttest virtualenv pretend pytest ];
+    checkInputs = with self; [ mock scripttest virtualenv pretend pytest ];
     # Pip wants pytest, but tests are not distributed
     doCheck = false;
 
@@ -20811,9 +20817,11 @@ in {
     name = "pyparsing-${version}";
     version = "2.1.10";
 
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
     src = pkgs.fetchurl {
-      url = "mirror://pypi/p/pyparsing/${name}.tar.gz";
-      sha256 = "811c3e7b0031021137fc83e051795025fcb98674d07eb8fe922ba4de53d39188";
+      url = "https://files.pythonhosted.org/packages/2b/f7/e5a178fc3ea4118a0edce2a8d51fc14e680c745cf4162e4285b437c43c94/pyparsing-2.1.10-py2.py3-none-any.whl";
+      sha256 = "67101d7acee692962f33dd30b5dce079ff532dd9aa99ff48d52a3dad51d2fe84";
     };
 
     # Not everything necessary to run the tests is included in the distribution
@@ -24372,18 +24380,24 @@ in {
 
 
   six = buildPythonPackage rec {
-    name = "six-1.10.0";
-
+    pname = "six";
+    version = "1.10.0";
+    name = "${pname}-${version}";
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
     src = pkgs.fetchurl {
-      url = "mirror://pypi/s/six/${name}.tar.gz";
-      sha256 = "0snmb8xffb3vsma0z67i0h0w2g2dy0p3gsgh9gi4i0kgc5l8spqh";
+      url = "https://files.pythonhosted.org/packages/c8/0a/b6723e1bc4c516cb687841499455a8505b44607ab535be01091c0f24f079/six-1.10.0-py2.py3-none-any.whl";
+      sha256 = "0ff78c403d9bccf5a425a6d31a12aa6b47f1c21ca4dc2573a7e2f32a97335eb1";
     };
 
-    buildInputs = with self; [ pytest ];
+    # checkInputs = with self; [ pytest ];
 
-    checkPhase = ''
-      py.test test_six.py
-    '';
+    # Wheel does not include tests. We would have to retrieve the tests from another source.
+    #checkPhase = ''
+    #  py.test test_six.py
+    #'';
+
+    #propagatedBuildInputs = optionals (!isPy3k) [ setuptools];
 
     meta = {
       description = "A Python 2 and 3 compatibility library";
@@ -27002,17 +27016,20 @@ EOF
   };
 
   wheel = buildPythonPackage rec {
-    name = "wheel-${version}";
+    pname = "wheel";
     version = "0.29.0";
+    name = "${pname}-${version}";
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
 
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/w/wheel/${name}.tar.gz";
-      sha256 = "1ebb8ad7e26b448e9caa4773d2357849bf80ff9e313964bcaf79cbf0201a1648";
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "ea8033fc9905804e652f75474d33410a07404c1a78dd3c949a66863bd1050ebd";
     };
 
-    buildInputs = with self; [ pytest pytestcov coverage ];
+    #checkInputs = with self; [ pytest pytestcov coverage jsonschema ];
 
-    propagatedBuildInputs = with self; [ jsonschema ];
+    #propagatedBuildInputs = with self; [  ];
 
     # We add this flag to ignore the copy installed by bootstrapped-pip
     installFlags = [ "--ignore-installed" ];
@@ -31788,13 +31805,20 @@ EOF
   };
 
   packaging = buildPythonPackage rec {
-    name = "packaging-16.8";
-    src = pkgs.fetchurl {
-      url = "mirror://pypi/p/packaging/${name}.tar.gz";
-      sha256 = "5d50835fdf0a7edf0b55e311b7c887786504efea1177abd7e69329a8e5ea619e";
+    pname = "packaging";
+    version = "16.8";
+    name = "${pname}-${version}";
+
+    format = "wheel";       # Wheel required for bootstrapping setuptools.
+    catchConflicts = false; # For bootstrapping
+    src = fetchPypi {
+      inherit pname version format;
+      sha256 = "99276dc6e3a7851f32027a68f1095cd3f77c148091b092ea867a351811cfe388";
     };
+
+    # checkInputs = with self; [ pytest pretend ];
     propagatedBuildInputs = with self; [ pyparsing six ];
-    buildInputs = with self; [ pytest pretend ];
+
     meta = with pkgs.stdenv.lib; {
       description = "Core utilities for Python packages";
       homepage = "https://github.com/pypa/packaging";
