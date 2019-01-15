From: "tbenst" <lensman@tylerbenster.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] cmtk: init at 3.3.1
Date: Tue, 15 Jan 2019 23:17:16 +0000
Message-ID: <54016.patch.ccafd31553c8@nixpkgs.nixlore.dev>
In-Reply-To: <54016@nixpkgs.nixlore.dev>
References: <54016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54016/commits/ccafd31553c807de4f52268aaea37cc1aebcac29
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/mkl/default.nix    | 93 +------------------
 .../python-modules/numpy/default.nix          |  3 -
 pkgs/games/steam/chrootenv.nix                |  4 +-
 pkgs/top-level/all-packages.nix               | 10 +-
 4 files changed, 6 insertions(+), 104 deletions(-)

diff --git a/pkgs/development/libraries/science/math/mkl/default.nix b/pkgs/development/libraries/science/math/mkl/default.nix
index aaa5470966c5..0801238fb121 100644
--- a/pkgs/development/libraries/science/math/mkl/default.nix
+++ b/pkgs/development/libraries/science/math/mkl/default.nix
@@ -1,28 +1,14 @@
-{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg, openmp }:
+{ stdenvNoCC, writeText, fetchurl, rpmextract, undmg }:
 /*
-<<<<<<< HEAD
-  Some mkl functions require openmp, but Intel does not add these to SO_NEEDED
-  and instructs users to put openmp on their LD_LIBRARY_PATH. Since the mkl
-  package is large and changes very infrequently, we make a fixed-output pkg
-  with the extracted RPM contents, then wrap it with an openmp-dependent
-  derivation with the appropriate setupHook. Note that we cannot add an
-  SO_NEEDED entry directly to the library via patchelf, since the license
-  prevents modification.
-*/
-let
-=======
   For details on using mkl as a blas provider for python packages such as numpy,
   numexpr, scipy, etc., see the Python section of the NixPkgs manual.
 */
 stdenvNoCC.mkDerivation rec {
   name = "mkl-${version}";
->>>>>>> upstream/master
   version = "${date}.${rel}";
   date = "2019.0";
   rel = "117";
 
-<<<<<<< HEAD
-=======
   src = if stdenvNoCC.isDarwin
     then
       (fetchurl {
@@ -77,7 +63,6 @@ stdenvNoCC.mkDerivation rec {
     then "00d49ls9vcjan1ngq2wx2q4p6lnm05zwh67hsmj7bnq43ykrfibw"
     else "1amagcaan0hk3x9v7gg03gkw02n066v4kmjb32yyzsy5rfrivb1a";
 
->>>>>>> upstream/master
   meta = with stdenvNoCC.lib; {
     description = "Intel Math Kernel Library";
     longDescription = ''
@@ -91,80 +76,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = [ "x86_64-linux" "x86_64-darwin" ];
     maintainers = [ maintainers.bhipple ];
   };
-
-  mkl-unwrapped = stdenvNoCC.mkDerivation rec {
-    name = "mkl-unwrapped-${version}";
-
-    src = if stdenvNoCC.isDarwin
-      then
-        (fetchurl {
-          url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13565/m_mkl_${version}.dmg";
-          sha256 = "1f1jppac7vqwn00hkws0p4njx38ajh0n25bsjyb5d7jcacwfvm02";
-        })
-      else
-        (fetchurl {
-          url = "http://registrationcenter-download.intel.com/akdlm/irc_nas/tec/13575/l_mkl_${version}.tgz";
-          sha256 = "1bf7i54iqlf7x7fn8kqwmi06g30sxr6nq3ac0r871i6g0p3y47sf";
-        });
-
-    buildInputs = if stdenvNoCC.isDarwin then [ undmg ] else [ rpmextract ];
-
-    buildPhase = if stdenvNoCC.isDarwin then ''
-        for f in Contents/Resources/pkg/*.tgz; do
-            tar xzvf $f
-        done
-    '' else ''
-      rpmextract rpm/intel-mkl-common-c-${date}-${rel}-${date}-${rel}.noarch.rpm
-      rpmextract rpm/intel-mkl-core-rt-${date}-${rel}-${date}-${rel}.x86_64.rpm
-    '';
-
-    installPhase = if stdenvNoCC.isDarwin then ''
-        mkdir -p $out/lib
-        cp -r compilers_and_libraries_${version}/mac/mkl/include $out/
-        cp -r compilers_and_libraries_${version}/mac/mkl/lib/* $out/lib/
-        cp -r compilers_and_libraries_${version}/licensing/mkl/en/license.txt $out/lib/
-    '' else ''
-        mkdir -p $out/lib
-        cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/include $out/
-        cp -r opt/intel/compilers_and_libraries_${version}/linux/mkl/lib/intel64_lin/* $out/lib/
-        cp license.txt $out/lib/
-    '';
-
-    # Per license agreement, do not modify the binary
-    dontStrip = true;
-    dontPatchELF = true;
-
-    # Since these are unmodified binaries from Intel, they do not depend on stdenv
-    # and we can make them fixed-output derivations for cache efficiency.
-    outputHashAlgo = "sha256";
-    outputHashMode = "recursive";
-    outputHash = if stdenvNoCC.isDarwin
-      then "1224dln7n8px1rk8biiggf77wjhxh8mzw0hd8zlyjm8i6j8w7i12"
-      else "0d8ai0wi8drp071acqkm1wv6vyg12010y843y56zzi1pql81xqvx";
-
-    inherit meta;
-  };
-
-  libvar = if stdenvNoCC.isDarwin then "DYLD_LIBRARY_PATH" else "LD_LIBRARY_PATH";
-in {
-  inherit mkl-unwrapped;
-
-  mkl = stdenvNoCC.mkDerivation {
-    name = "mkl-${version}";
-    inherit meta;
-
-    buildCommand = ''
-      mkdir -p $out/nix-support
-      for f in ${mkl-unwrapped}/*; do
-          ln -s $f $out/
-      done
-
-      cat << EOM > $out/nix-support/setup-hook
-      addOpenmp() {
-          addToSearchPath ${libvar} ${openmp}/lib
-      }
-      addEnvHooks "$targetOffset" addOpenmp
-      EOM
-    '';
-  };
 }
diff --git a/pkgs/development/python-modules/numpy/default.nix b/pkgs/development/python-modules/numpy/default.nix
index 6caf5e59d5e0..d66cbd77bbc5 100644
--- a/pkgs/development/python-modules/numpy/default.nix
+++ b/pkgs/development/python-modules/numpy/default.nix
@@ -28,9 +28,6 @@ in buildPythonPackage rec {
   nativeBuildInputs = [ gfortran pytest ];
   buildInputs = [ blas ];
 
-  # If the blas imlementation is MKL, we need to propagate it for the setup-hook.
-  propagatedBuildInputs = [ ] ++ lib.optional (blasImplementation == "mkl") blas;
-
   patches = lib.optionals (python.hasDistutilsCxxPatch or false) [
     # We patch cpython/distutils to fix https://bugs.python.org/issue1222585
     # Patching of numpy.distutils is needed to prevent it from undoing the
diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 015d794f26af..c31b8b222168 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -202,7 +202,7 @@ in buildFHSUserEnv rec {
     **
     WARNING: Steam is not set up. Add the following options to /etc/nixos/configuration.nix
     and then run \`sudo nixos-rebuild switch\`:
-    {
+    { 
       hardware.opengl.driSupport32Bit = true;
       hardware.pulseaudio.support32Bit = true;
     }
@@ -232,7 +232,7 @@ in buildFHSUserEnv rec {
       fi
       shift
       ${lib.optionalString (!nativeOnly) "export LD_LIBRARY_PATH=${lib.concatStringsSep ":" ldPath}:$LD_LIBRARY_PATH"}
-      exec -- julia "$@"
+      exec -- "$run" "$@"
     '';
   };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d3762fe8886a..a01c3ffc5c07 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16395,8 +16395,6 @@ in
 
   cmatrix = callPackage ../applications/misc/cmatrix { };
 
-  cmtk = callPackage ../applications/science/biology/cmtk { };
-
   cmus = callPackage ../applications/audio/cmus {
     inherit (darwin.apple_sdk.frameworks) CoreAudio;
     libjack = libjack2;
@@ -21440,6 +21438,8 @@ in
 
   bftools = callPackage ../applications/science/biology/bftools { };
 
+  cmtk = callPackage ../applications/science/biology/cmtk { }; 
+
   conglomerate = callPackage ../applications/science/biology/conglomerate { };
 
   dcm2niix = callPackage ../applications/science/biology/dcm2niix { };
@@ -21581,11 +21581,7 @@ in
 
   m4rie = callPackage ../development/libraries/science/math/m4rie { };
 
-  mkl-pkgs = callPackage ../development/libraries/science/math/mkl {
-    inherit (llvmPackages) openmp;
-  };
-
-  inherit (mkl-pkgs) mkl mkl-unwrapped;
+  mkl = callPackage ../development/libraries/science/math/mkl { };
 
   nasc = callPackage ../applications/science/math/nasc { };
 
