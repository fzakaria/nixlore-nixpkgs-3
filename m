From: "Benjamin Hipple" <bhipple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkl: wrap with openmp in LD_LIBRARY_PATH
Date: Tue, 23 Oct 2018 22:21:12 +0000
Message-ID: <48926.patch.e8c645845483@nixpkgs.nixlore.dev>
In-Reply-To: <48926@nixpkgs.nixlore.dev>
References: <48926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48926/commits/e8c645845483a5ce18019e783b9d8e25267d4956
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #48876. We could also fix this in `numpy` itself, but since any other
package using the multi-threaded portions of `mkl` needs this, it makes sense to
fix it in the source itself.

As mentioned, the upstream binary is very large, so we create a wrapper package
for the openmp-dependent setup hook to avoid rebuilding `mkl` itself.

With this fix, the setup-hook allows us to simplify `numexpr`; likewise, both
`numpy` and `numexpr` pass all of their test cases.
---
 .../libraries/science/math/mkl/default.nix    | 152 ++++++++++--------
 .../python-modules/numexpr/default.nix        |   8 +-
 .../python-modules/numpy/default.nix          |   5 +-
 pkgs/top-level/all-packages.nix               |   6 +-
 4 files changed, 95 insertions(+), 76 deletions(-)

diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
index 37814047f975..36e372bc0074 100644
--- a/pkgs/development/libraries/science/math/mkl/default.nix
+++ b/pkgs/development/libraries/science/math/mkl/default.nix
@@ -1,74 +1,18 @@
-{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg }:
+{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg, openmp }:
 /*
-  Some (but not all) mkl functions require openmp, but Intel does not add these
-  to SO_NEEDED and instructs users to put openmp on their LD_LIBRARY_PATH. If
-  you are using mkl and your library/application is using some of the functions
-  that require openmp, add a setupHook like this to your package:
-
-  setupHook = writeText "setup-hook.sh" ''
-    addOpenmp() {
-        addToSearchPath LD_LIBRARY_PATH ${openmp}/lib
-    }
-    addEnvHooks "$targetOffset" addOpenmp
-  '';
-
-  We do not add the setup hook here, because avoiding it allows this large
-  package to be a fixed-output derivation with better cache efficiency.
- */
-
-stdenvNoCC.mkDerivation rec {
-  name = "mkl-${version}";
+  Some mkl functions require openmp, but Intel does not add these to SO_NEEDED
+  and instructs users to put openmp on their LD_LIBRARY_PATH. Since the mkl
+  package is large and changes very infrequently, we make a fixed-output pkg
+  with the extracted RPM contents, then wrap it with an openmp-dependent
+  derivation with the appropriate setupHook. Note that we cannot add an
+  SO_NEEDED entry directly to the library via patchelf, since the license
+  prevents modification.
+*/
+let
   version = "${date}.${rel}";
   date = "2019.0";
   rel = "117";
 
-  src = if stdenvNoCC.isDarwin
-    then
-      (fetchurl {
-        url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13565/m_mkl_${version}.dmg";
-        sha256 = "1f1jppac7vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";
-      })
-    else
-      (fetchurl {
-        url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13575/l_mkl_${version}.tgz";
-        sha256 = "1bf7i54iqlf7x7fn8kqwmi06g30sxr6nq3ac0r871i6g0p3y47sf";
-      });
-
-  buildInputs = if stdenvNoCC.isDarwin then [ undmg ] else [ rpmextract ];
-
-  buildPhase = if stdenvNoCC.isDarwin then ''
-      for f in Contents/Resources/pkg/*.tgz; do
-          tar xzvf $f
-      done
-  '' else ''
-    rpmextract rpm/intel-mkl-common-c-${date}-${rel}-${date}-${rel}.noarch.rpm
-    rpmextract rpm/intel-mkl-core-rt-${date}-${rel}-${date}-${rel}.x86_64.rpm
-  '';
-
-  installPhase = if stdenvNoCC.isDarwin then ''
-      mkdir -p $out/lib
-      cp -r compilers_and_libraries_${version}/mac/mkl/include $out/
-      cp -r compilers_and_libraries_${version}/mac/mkl/lib/* $out/lib/
-      cp -r compilers_and_libraries_${version}/licensing/mkl/en/license.txt $out/lib/
-  '' else ''
-      mkdir -p $out/lib
-      cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/include $out/
-      cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/lib/intel64_lin/* $out/lib/
-      cp license.txt $out/lib/
-  '';
-
-  # Per license agreement, do not modify the binary
-  dontStrip = true;
-  dontPatchELF = true;
-
-  # Since these are unmodified binaries from Intel, they do not depend on stdenv
-  # and we can make them fixed-output derivations for cache efficiency.
-  outputHashAlgo = "sha256";
-  outputHashMode = "recursive";
-  outputHash = if stdenvNoCC.isDarwin
-    then "1224dln7n8px1rk8biiggf77wjhxh8mzw0hd8zlyjm8i6j8w7i12"
-    else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
-
   meta = with stdenvNoCC.lib; {
     description = "Intel Math Kernel Library";
     longDescription = ''
@@ -82,4 +26,80 @@ stdenvNoCC.mkDerivation rec {
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = [ maintainers.bhipple ];
   };
+
+  mkl-unwrapped = stdenvNoCC.mkDerivation rec {
+    name = "mkl-unwrapped-${version}";
+
+    src = if stdenvNoCC.isDarwin
+      then
+        (fetchurl {
+          url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13565/m_mkl_${version}.dmg";
+          sha256 = "1f1jppac7vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";
+        })
+      else
+        (fetchurl {
+          url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13575/l_mkl_${version}.tgz";
+          sha256 = "1bf7i54iqlf7x7fn8kqwmi06g30sxr6nq3ac0r871i6g0p3y47sf";
+        });
+
+    buildInputs = if stdenvNoCC.isDarwin then [ undmg ] else [ rpmextract ];
+
+    buildPhase = if stdenvNoCC.isDarwin then ''
+        for f in Contents/Resources/pkg/*.tgz; do
+            tar xzvf $f
+        done
+    '' else ''
+      rpmextract rpm/intel-mkl-common-c-${date}-${rel}-${date}-${rel}.noarch.rpm
+      rpmextract rpm/intel-mkl-core-rt-${date}-${rel}-${date}-${rel}.x86_64.rpm
+    '';
+
+    installPhase = if stdenvNoCC.isDarwin then ''
+        mkdir -p $out/lib
+        cp -r compilers_and_libraries_${version}/mac/mkl/include $out/
+        cp -r compilers_and_libraries_${version}/mac/mkl/lib/* $out/lib/
+        cp -r compilers_and_libraries_${version}/licensing/mkl/en/license.txt $out/lib/
+    '' else ''
+        mkdir -p $out/lib
+        cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/include $out/
+        cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/lib/intel64_lin/* $out/lib/
+        cp license.txt $out/lib/
+    '';
+
+    # Per license agreement, do not modify the binary
+    dontStrip = true;
+    dontPatchELF = true;
+
+    # Since these are unmodified binaries from Intel, they do not depend on stdenv
+    # and we can make them fixed-output derivations for cache efficiency.
+    outputHashAlgo = "sha256";
+    outputHashMode = "recursive";
+    outputHash = if stdenvNoCC.isDarwin
+      then "1224dln7n8px1rk8biiggf77wjhxh8mzw0hd8zlyjm8i6j8w7i12"
+      else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
+
+    inherit meta;
+  };
+
+  libvar = if stdenvNoCC.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
+in {
+  inherit mkl-unwrapped;
+
+  mkl = stdenvNoCC.mkDerivation {
+    name = "mkl-${version}";
+    inherit meta;
+
+    buildCommand = ''
+      mkdir -p $out/nix-support
+      for f in ${mkl-unwrapped}/*; do
+          ln -s $f $out/
+      done
+
+      cat << EOM > $out/nix-support/setup-hook
+      addOpenmp() {
+          addToSearchPath ${libvar} ${openmp}/lib
+      }
+      addEnvHooks "$targetOffset" addOpenmp
+      EOM
+    '';
+  };
 }
diff --git a/pkgs/development/python-modules/numexpr/default.nix b/pkgs/development/python-modules/numexpr/default.nix
index acf41fb539e3..280b11706a17 100644
--- a/pkgs/development/python-modules/numexpr/default.nix
+++ b/pkgs/development/python-modules/numexpr/default.nix
@@ -3,7 +3,6 @@
 , fetchPypi
 , python
 , numpy
-, llvmPackages ? null
 }:
 
 buildPythonPackage rec {
@@ -16,16 +15,11 @@ buildPythonPackage rec {
   };
 
   # Remove existing site.cfg, use the one we built for numpy.
-  # Somehow openmp needs to be added to LD_LIBRARY_PATH
-  # https://software.intel.com/en-us/forums/intel-system-studio/topic/611682
   preBuild = ''
     rm site.cfg
     ln -s ${numpy.cfg} site.cfg
-    export LD_LIBRARY_PATH=${llvmPackages.openmp}/lib
   '';
 
-  buildInputs = [] ++ lib.optional (numpy.blasImplementation == "mkl") llvmPackages.openmp;
-
   propagatedBuildInputs = [ numpy ];
 
   # Run the test suite.
@@ -47,4 +41,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/pydata/numexpr";
     license = lib.licenses.mit;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 5710c9cc7a4e..1711aefe49c9 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -28,6 +28,9 @@ in buildPythonPackage rec {
   nativeBuildInputs = [ gfortran pytest ];
   buildInputs = [ blas ];
 
+  # If the blas imlementation is MKL, we need to propagate it for the setup-hook.
+  propagatedBuildInputs = [ ] ++ lib.optional (blasImplementation == "mkl") blas;
+
   patches = lib.optionals (python.hasDistutilsCxxPatch or false) [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
     # Patching of numpy.distutils is needed to prevent it from undoing the
@@ -71,8 +74,6 @@ in buildPythonPackage rec {
     inherit blasImplementation cfg;
   };
 
-  doCheck = blasImplementation != "mkl";
-
   # Disable two tests
   # - test_f2py: f2py isn't yet on path.
   # - test_large_file_support: takes a long time and can cause the machine to run out of disk space
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0beecbb1db54..ee79505d68a6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21190,7 +21190,11 @@ with pkgs;
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
 
-  mkl = callPackage ../development/libraries/science/math/mkl { };
+  mkl-pkgs = callPackage ../development/libraries/science/math/mkl {
+    inherit (llvmPackages) openmp;
+  };
+
+  inherit (mkl-pkgs) mkl mkl-unwrapped;
 
   nasc = callPackage ../applications/science/math/nasc { };
 
