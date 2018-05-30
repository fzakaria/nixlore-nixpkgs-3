From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] for now fails with
Date: Wed, 30 May 2018 17:07:36 +0000
Message-ID: <41264.patch.7c9ec5761346@nixpkgs.nixlore.dev>
In-Reply-To: <41264@nixpkgs.nixlore.dev>
References: <41264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41264/commits/7c9ec5761346e1c6061ce85c73e482d0c57278e7
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Modules to scan:  ['antenna', 'applications', 'bridge', 'buildings', 'config-store', 'core', 'csma', 'energy', 'fd-net-device', 'internet', 'lr-wpan', 'lte', 'mobility', 'mpi', 'network', 'point-to-point', 'point-to-point-layout', 'propagation', 'spectrum', 'stats', 'traffic-control', 'uan', 'virtual-net-device', 'wave', 'wifi', 'wimax']
api-scan-gcc_ILP32
api-scan-gcc_ILP32
api-scan-gcc_ILP32
api-scan-gcc_ILP32
Traceback (most recent call last):
  File "/home/teto/scratch/source/bindings/python/ns3modulescan-modular.py", line 7, in <module>
    from pybindgen.castxmlparser import ModuleParser, PygenClassifier, PygenSection, WrapperWarning, find_declaration_from_name
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/site-packages/pybindgen/castxmlparser.py", line 56, in <module>
    from cxxfilt import demangle
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/site-packages/cxxfilt/__init__.py", line 42, in <module>
    libcxx = ctypes.CDLL(find_any_library('c++', 'stdc++'))
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/ctypes/__init__.py", line 366, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: libstdc++.so.6: cannot open shared object file: No such file or directory
Traceback (most recent call last):
  File "/home/teto/scratch/source/bindings/python/ns3modulescan-modular.py", line 7, in <module>
    from pybindgen.castxmlparser import ModuleParser, PygenClassifier, PygenSection, WrapperWarning, find_declaration_from_name
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/site-packages/pybindgen/castxmlparser.py", line 56, in <module>
    from cxxfilt import demangle
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/site-packages/cxxfilt/__init__.py", line 42, in <module>
    libcxx = ctypes.CDLL(find_any_library('c++', 'stdc++'))
  File "/nix/store/asc432y7qzm5b76d2by2w71g2lp5lrx0-python-2.7.14-env/lib/python2.7/ctypes/__init__.py", line 366, in __init__
    self._handle = _dlopen(self._name, mode)
OSError: libstdc++.so.6: cannot open shared object file: No such file or directory
Traceback (most recent call last):
  File "/home/teto/scratch/source/bindings/python/ns3modulescan-modular.py", line 7, in <module>
---
 .../libraries/science/networking/ns3/default.nix          | 8 ++++----
 pkgs/development/python-modules/pybindgen/default.nix     | 1 +
 pkgs/top-level/python-packages.nix                        | 2 ++
 3 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/networking/ns3/default.nix b/pkgs/development/libraries/science/networking/ns3/default.nix
index 097e5b6f8841..085a75cd3636 100644
--- a/pkgs/development/libraries/science/networking/ns3/default.nix
+++ b/pkgs/development/libraries/science/networking/ns3/default.nix
@@ -21,7 +21,7 @@
 , dia, tetex ? null, ghostscript ? null, texlive ? null
 
 # generates python bindings
-, generateBindings ? false, ncurses ? null
+, pythonSupport ? false, ncurses ? null
 
 # All modules can be enabled by choosing 'all_modules'.
 # we include here the DCE mandatory ones
@@ -33,7 +33,7 @@
 let
   pythonEnv = python.withPackages(ps:
     stdenv.lib.optional withManual ps.sphinx
-    ++ stdenv.lib.optionals generateBindings (with ps;[ pybindgen pygccxml ])
+    ++ stdenv.lib.optionals pythonSupport (with ps;[ pybindgen pygccxml ])
   );
 in
 stdenv.mkDerivation rec {
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
   };
 
   # ncurses is a hidden dependency of waf when checking python
-  buildInputs = lib.optionals generateBindings [ castxml ncurses ]
+  buildInputs = lib.optionals pythonSupport [ castxml ncurses ]
     ++ stdenv.lib.optional enableDoxygen [ doxygen graphviz imagemagick ]
     ++ stdenv.lib.optional withManual [ dia tetex ghostscript texlive.combined.scheme-medium ];
 
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
       "--with-python=${pythonEnv.interpreter}"
   ]
   ++ optional (build_profile != null) "--build-profile=${build_profile}"
-  ++ optional generateBindings "--apiscan=all"
+  ++ optional pythonSupport "--apiscan=all"
   ++ optional withExamples " --enable-examples "
   ++ optional doCheck " --enable-tests "
   ;
diff --git a/pkgs/development/python-modules/pybindgen/default.nix b/pkgs/development/python-modules/pybindgen/default.nix
index 9b5991a424c9..46d2bc65cca2 100644
--- a/pkgs/development/python-modules/pybindgen/default.nix
+++ b/pkgs/development/python-modules/pybindgen/default.nix
@@ -9,6 +9,7 @@ buildPythonPackage rec {
   };
 
   buildInputs = [ setuptools_scm ];
+  propagatedBuildInputs = [ cxxfilt pygccxml ];
 
   checkInputs = [ pygccxml ];
 
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc608eacb1a2..6298d2122546 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -282,6 +282,8 @@ in {
 
   cozy = callPackage ../development/python-modules/cozy { };
 
+  cxxfilt = callPackage ../development/python-modules/cxxfilt { };
+
   dendropy = callPackage ../development/python-modules/dendropy { };
 
   dependency-injector = callPackage ../development/python-modules/dependency-injector { };
