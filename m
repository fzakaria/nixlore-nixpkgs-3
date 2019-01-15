From: "tbenst" <sol@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] added openmp mkl patch from upstream pull request
Date: Tue, 15 Jan 2019 23:17:06 +0000
Message-ID: <54016.patch.8a824594f846@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/8a824594f846754534b5e25d0d95c0d4d4ac3d02
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/mkl/default.nix    | 152 ++++++++++--------
 .../python-modules/numexpr/default.nix        |   8 +-
 .../python-modules/numpy/default.nix          |   3 +
 pkgs/top-level/all-packages.nix               |   6 +-
 4 files changed, 101 insertions(+), 68 deletions(-)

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
index 6e237b2bd9ed..280b11706a17 100644
--- a/pkgs/development/python-modules/numexpr/default.nix
+++ b/pkgs/development/python-modules/numexpr/default.nix
@@ -14,6 +14,12 @@ buildPythonPackage rec {
     sha256 = "ee8bc7201aa2f1962c67d27c326a11eef9df887d7b87b1278a1d4e722bf44375";
   };
 
+  # Remove existing site.cfg, use the one we built for numpy.
+  preBuild = ''
+    rm site.cfg
+    ln -s ${numpy.cfg} site.cfg
+  '';
+
   propagatedBuildInputs = [ numpy ];
 
   # Run the test suite.
@@ -35,4 +41,4 @@ buildPythonPackage rec {
     homepage = "https://github.com/pydata/numexpr";
     license = lib.licenses.mit;
   };
-}
\ No newline at end of file
+}
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 87428f4563d9..5bf4bacce6ab 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -14,6 +14,9 @@ buildPythonPackage rec {
   nativeBuildInputs = [ gfortran pytest ];
   buildInputs = [ blas ];
 
+  # If the blas imlementation is MKL, we need to propagate it for the setup-hook.
+  propagatedBuildInputs = [ ] ++ lib.optional (blasImplementation == "mkl") blas;
+
   patches = lib.optionals (python.hasDistutilsCxxPatch or false) [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
     # Patching of numpy.distutils is needed to prevent it from undoing the
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1eca1c2ac810..618b5b493dfb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21283,7 +21283,11 @@ with pkgs;
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
 
-  mkl = callPackage ../development/libraries/science/math/mkl { };
+  mkl-pkgs = callPackage ../development/libraries/science/math/mkl {
+    inherit (llvmPackages) openmp;
+  };
+
+  inherit (mkl-pkgs) mkl mkl-unwrapped;
 
   nasc = callPackage ../applications/science/math/nasc { };
 
