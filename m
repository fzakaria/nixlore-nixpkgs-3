From: "Travis Athougies" <travis@athougies.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/80] Python extension cross-compilation
Date: Thu, 23 May 2019 20:54:42 +0000
Message-ID: <61972.patch.deb943c94a1f@nixpkgs.nixlore.dev>
In-Reply-To: <61972@nixpkgs.nixlore.dev>
References: <61972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61972/commits/deb943c94a1f5d730eec97e92ae7c4b56677ae27
X-GitHub-Login: tathougies
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python/build-python-package-common.nix    |  4 +-
 .../build-python-package-setuptools.nix       | 57 +++++++++++++++++--
 .../python/cpython/2.7/default.nix            |  1 +
 .../python/cpython/3.4/default.nix            |  2 +
 .../python/cpython/3.5/default.nix            |  2 +
 .../python/cpython/3.6/default.nix            |  1 +
 .../python/cpython/3.7/default.nix            |  2 +
 .../python/mk-python-derivation.nix           |  8 ++-
 .../interpreters/python/pypy/2.7/default.nix  |  2 +
 .../interpreters/python/run_setup_cross.py    | 42 ++++++++++++++
 10 files changed, 112 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/development/interpreters/python/run_setup_cross.py

diff --git a/pkgs/development/interpreters/python/build-python-package-common.nix b/pkgs/development/interpreters/python/build-python-package-common.nix
index 2b383fe985d1..bfd1958804eb 100644
--- a/pkgs/development/interpreters/python/build-python-package-common.nix
+++ b/pkgs/development/interpreters/python/build-python-package-common.nix
@@ -10,7 +10,7 @@
 , ... } @ attrs:
 
 attrs // {
-  buildInputs = buildInputs ++ [ bootstrapped-pip ];
+  buildInputs = buildInputs ++ [ python.nativePython.pkgs.bootstrapped-pip ];
 
   configurePhase = attrs.configurePhase or ''
     runHook preConfigure
@@ -24,7 +24,7 @@ attrs // {
     export PYTHONPATH="$out/${python.sitePackages}:$PYTHONPATH"
 
     pushd dist
-    ${bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild
+    ${python.nativePython.pkgs.bootstrapped-pip}/bin/pip install *.whl --no-index --prefix=$out --no-cache ${toString installFlags} --build tmpbuild
     popd
 
     runHook postInstall
diff --git a/pkgs/development/interpreters/python/build-python-package-setuptools.nix b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
index bc512357acd5..338d0c02f54b 100644
--- a/pkgs/development/interpreters/python/build-python-package-setuptools.nix
+++ b/pkgs/development/interpreters/python/build-python-package-setuptools.nix
@@ -16,23 +16,70 @@
 , ... } @ attrs:
 
 let
+  isCross = python.stdenv.buildPlatform != python.stdenv.hostPlatform;
+
   # use setuptools shim (so that setuptools is imported before distutils)
   # pip does the same thing: https://github.com/pypa/pip/pull/3265
   setuppy = ./run_setup.py;
 
-in attrs // {
+  crossBuild = lib.optionalString isCross ''
+    echo Cross building python extension
+    export CROSS_COMPILE=${python.stdenv.cc.targetPrefix}
+    export PYTHONXCPREFIX=${python}
+    export CC="${python.stdenv.cc}/bin/${python.stdenv.cc.targetPrefix}cc"
+    export LDSHARED="${python.stdenv.cc}/bin/${python.stdenv.cc.targetPrefix}cc -shared"
+  '';
+
+
+  abiName = abi: builtins.replaceStrings ["musl"] ["gnu"] abi;
+  cpuName = cpu: if cpu.family == "arm"
+                 then (if cpu.bits == 64 then "arm64" else "arm")
+		 else cpu.name;
+
+  pySuffix = platform: "${cpuName platform.parsed.cpu}-${platform.parsed.kernel.name}-${abiName platform.parsed.abi.name}";
+
+  crossFixup = lib.optionalString isCross ''
+    echo "Fixing python cross-compiled modules"
+    build_so_suffix=${pySuffix python.stdenv.buildPlatform}
+    host_so_suffix=${pySuffix python.stdenv.hostPlatform}
+
+    for library in $( find "$out/lib" -name \*.so ); do
+      echo "Fixing up $library"
+      newName=$(echo $library | sed s/$build_so_suffix/$host_so_suffix/)
+      basename=$(basename $library)
+      newBaseName=$(basename $newName)
+
+      if [ "$library" != "$newName" ]; then
+        mv $library $newName
+
+        for record in $( find "$out/lib" -name RECORD ); do
+          substituteInPlace $record --replace $basename $newBaseName
+        done
+      fi
+    done
+
+    ${attrs.preFixup or ""}
+  '';
+
+  setupPython = python.nativePython.interpreter;
+
+  crossIncludeDir = "${python}/include/python${python.majorVersion}";
+  setupPyBuildFlagsComplete = lib.optional isCross "-I${crossIncludeDir}" ++setupPyBuildFlags;
+
+  crossAttrs = if isCross then { preFixup =  crossFixup; catchConflicts = false; } else  {};
+in attrs // crossAttrs // {
   # we copy nix_run_setup over so it's executed relative to the root of the source
   # many project make that assumption
   buildPhase = attrs.buildPhase or ''
-    runHook preBuild
+    ${crossBuild}runHook preBuild
     cp ${setuppy} nix_run_setup
-    ${python.interpreter} nix_run_setup ${lib.optionalString (setupPyBuildFlags != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlags))} bdist_wheel
+    ${setupPython} nix_run_setup ${lib.optionalString (setupPyBuildFlagsComplete != []) ("build_ext " + (lib.concatStringsSep " " setupPyBuildFlagsComplete))} bdist_wheel
     runHook postBuild
   '';
 
   installCheckPhase = attrs.checkPhase or ''
     runHook preCheck
-    ${python.interpreter} nix_run_setup test
+    ${python.nativePython.interpreter} nix_run_setup test
     runHook postCheck
   '';
 
@@ -49,7 +96,7 @@ in attrs // {
       export PATH="$tmp_path/bin:$PATH"
       export PYTHONPATH="$tmp_path/${python.sitePackages}:$PYTHONPATH"
       mkdir -p $tmp_path/${python.sitePackages}
-      ${bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path >&2
+      ${python.nativePython.pkgs.bootstrapped-pip}/bin/pip install -e . --prefix $tmp_path >&2
     fi
     ${postShellHook}
   '';
diff --git a/pkgs/development/interpreters/python/cpython/2.7/default.nix b/pkgs/development/interpreters/python/cpython/2.7/default.nix
index 7be3e7c0d307..ca811a17c81c 100644
--- a/pkgs/development/interpreters/python/cpython/2.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/2.7/default.nix
@@ -260,6 +260,7 @@ in stdenv.mkDerivation ({
       isPy2 = true;
       isPy27 = true;
       interpreter = "${self}/bin/${executable}";
+      nativePython = buildPackages.python27;
     };
 
     enableParallelBuilding = true;
diff --git a/pkgs/development/interpreters/python/cpython/3.4/default.nix b/pkgs/development/interpreters/python/cpython/3.4/default.nix
index 18b90cd1da46..377491a7e1e8 100644
--- a/pkgs/development/interpreters/python/cpython/3.4/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.4/default.nix
@@ -14,6 +14,7 @@
 , self
 , CF, configd
 , python-setup-hook
+, buildPackages
 # For the Python package set
 , packageOverrides ? (self: super: {})
 }:
@@ -189,6 +190,7 @@ in stdenv.mkDerivation {
     isPy34 = true;
     is_py3k = true;  # deprecated
     interpreter = "${self}/bin/${executable}";
+    nativePython = buildPackages.python34;
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/interpreters/python/cpython/3.5/default.nix b/pkgs/development/interpreters/python/cpython/3.5/default.nix
index 92c277aacd4f..64fcc2f28a92 100644
--- a/pkgs/development/interpreters/python/cpython/3.5/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.5/default.nix
@@ -14,6 +14,7 @@
 , self
 , CF, configd
 , python-setup-hook
+, buildPackages
 # For the Python package set
 , packageOverrides ? (self: super: {})
 }:
@@ -188,6 +189,7 @@ in stdenv.mkDerivation {
     isPy3 = true;
     isPy35 = true;
     interpreter = "${self}/bin/${executable}";
+    nativePython = buildPackages.python35;
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/interpreters/python/cpython/3.6/default.nix b/pkgs/development/interpreters/python/cpython/3.6/default.nix
index 5b5041f5bcd3..5bec1659c7c3 100644
--- a/pkgs/development/interpreters/python/cpython/3.6/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.6/default.nix
@@ -210,6 +210,7 @@ in stdenv.mkDerivation {
     isPy36 = true;
     is_py3k = true;  # deprecated
     interpreter = "${self}/bin/${executable}";
+    nativePython = buildPackages.python36;
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/interpreters/python/cpython/3.7/default.nix b/pkgs/development/interpreters/python/cpython/3.7/default.nix
index be503d29b3a7..77e557da3a61 100644
--- a/pkgs/development/interpreters/python/cpython/3.7/default.nix
+++ b/pkgs/development/interpreters/python/cpython/3.7/default.nix
@@ -14,6 +14,7 @@
 , self
 , CF, configd
 , python-setup-hook
+, buildPackages
 # For the Python package set
 , packageOverrides ? (self: super: {})
 }:
@@ -173,6 +174,7 @@ in stdenv.mkDerivation {
     isPy37 = true;
     is_py3k = true;  # deprecated
     interpreter = "${self}/bin/${executable}";
+    nativePython = buildPackages.python37;
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 63ffdbb8c0ac..c6bb491c472b 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -87,7 +87,11 @@ toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
   doInstallCheck = doCheck;
   installCheckInputs = checkInputs;
 
-  postFixup = lib.optionalString (!dontWrapPythonPrograms) ''
+  postFixup = lib.optionalString (python.stdenv.buildPlatform != python.stdenv.hostPlatform) ''
+    for executable in $out/bin/*; do
+      substituteInPlace $executable --replace ${python.nativePython.interpreter} ${python.interpreter}
+    done
+  '' + lib.optionalString (!dontWrapPythonPrograms) ''
     wrapPythonPrograms
   '' + lib.optionalString removeBinBytecode ''
     if [ -d "$out/bin" ]; then
@@ -98,7 +102,7 @@ toPythonModule (python.stdenv.mkDerivation (builtins.removeAttrs attrs [
     # Check if we have two packages with the same name in the closure and fail.
     # If this happens, something went wrong with the dependencies specs.
     # Intentionally kept in a subdirectory, see catch_conflicts/README.md.
-    ${python.interpreter} ${./catch_conflicts}/catch_conflicts.py
+    ${python.nativePython.interpreter} ${./catch_conflicts}/catch_conflicts.py
   '' + attrs.postFixup or '''';
 
   meta = {
diff --git a/pkgs/development/interpreters/python/pypy/2.7/default.nix b/pkgs/development/interpreters/python/pypy/2.7/default.nix
index d95707ecb22d..391edd4c77e7 100644
--- a/pkgs/development/interpreters/python/pypy/2.7/default.nix
+++ b/pkgs/development/interpreters/python/pypy/2.7/default.nix
@@ -3,6 +3,7 @@
 , sqlite, openssl, ncurses, python, expat, tcl, tk, tix, xlibsWrapper, libX11
 , makeWrapper, callPackage, self, gdbm, db
 , python-setup-hook
+, buildPackages
 # For the Python package set
 , packageOverrides ? (self: super: {})
 }:
@@ -128,6 +129,7 @@ in stdenv.mkDerivation rec {
     isPypy = true;
     buildEnv = callPackage ../../wrapper.nix { python = self; inherit (pythonPackages) requiredPythonModules; };
     interpreter = "${self}/bin/${executable}";
+    nativePython = buildPackages.pypy27;
     withPackages = import ../../with-packages.nix { inherit buildEnv pythonPackages;};
     pkgs = pythonPackages;
   };
diff --git a/pkgs/development/interpreters/python/run_setup_cross.py b/pkgs/development/interpreters/python/run_setup_cross.py
new file mode 100644
index 000000000000..e09edc98c65a
--- /dev/null
+++ b/pkgs/development/interpreters/python/run_setup_cross.py
@@ -0,0 +1,42 @@
+# -*- coding: utf-8 -*-
+
+import setuptools
+import tokenize
+
+from distutils import sysconfig
+
+__file__='setup.py';
+
+sysconfig._config_vars = None
+sysconfig.get_config_var("LDSHARED")
+sysconfig._config_vars["SHLIB_SUFFIX"] = 
+
+exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
+# -*- coding: utf-8 -*-
+
+import sys
+import os
+import setuptools
+import tokenize
+
+from distutils import sysconfig
+
+__file__='setup.py';
+
+_get_python_lib = sysconfig.get_python_lib
+def get_python_lib(plat_specific=0, standard_lib=0, prefix=None):
+    if 'PYTHONXCPREFIX' in os.environ:
+        print("Setting prefix")
+        prefix = os.environ['PYTHONXCPREFIX']
+
+    return _get_python_lib(plat_specific, standard_lib, prefix)
+
+sysconfig.get_python_lib = get_python_lib
+sysconfig.PREFIX = sysconfig.EXEC_PREFIX = os.environ['PYTHONXCPREFIX']
+sysconfig._config_vars = None
+sysconfig.get_config_var("LDSHARED")
+
+print("Include is ", sysconfig.get_config_var('CFLAGS'), sys.modules['sysconfig'])
+
+print("Running setup cross")
+exec(compile(getattr(tokenize, 'open', open)(__file__).read().replace('\\r\\n', '\\n'), __file__, 'exec'))
