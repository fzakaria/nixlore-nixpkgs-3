From: "Alexander V. Nikolaev" <avn@avnik.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ffado: finish mixer splitting
Date: Wed, 20 Jun 2018 07:04:37 +0000
Message-ID: <42294.patch.3b07e9fdc486@nixpkgs.nixlore.dev>
In-Reply-To: <42294@nixpkgs.nixlore.dev>
References: <42294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42294/commits/3b07e9fdc48627c705216533ab6198100d82f952
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ffado/default.nix | 49 +++++++++++-------------
 pkgs/top-level/all-packages.nix          |  4 +-
 2 files changed, 25 insertions(+), 28 deletions(-)

diff --git a/pkgs/os-specific/linux/ffado/default.nix b/pkgs/os-specific/linux/ffado/default.nix
index dc6be48cabf6..1cab7e4523b6 100644
--- a/pkgs/os-specific/linux/ffado/default.nix
+++ b/pkgs/os-specific/linux/ffado/default.nix
@@ -3,25 +3,19 @@
 , alsaLib, dbus, dbus_cplusplus
 
 # Optional dependencies
-, pyqt4 ? null, dbus-python ? null, xdg_utils ? null
-
-# Other Flags
-, libOnly ? false
+, pyqt4 ? null, dbus-python ? null
+
+# ffado contain two (actually) independed packages core libraries and mixer,
+# each of them have completely independed set of dependencies, and mixer even
+# not use libraries for core packages. So `mixerOnly` parameter change logic of
+# these expression, patching out all-but-mixer. Otherwise we have perfect build loop
+# (via ffado -> pyqt4 -> qt4 -> pulseaudio -> ffado)
+, mixerOnly ? false
 }:
 
 let
-
-  shouldUsePkg = pkg: if pkg != null && pkg.meta.available then pkg else null;
-
-# Mixer/tools dependencies
-# FIXME: can we build mixer separately? Then we can farewell `libOnly` mode
-# (otherwise we have perfect loop via qt -> pulseaudio -> jack -> ffado -> qt)
-# FIXME: it should work with pyqt5 as well (so we can farewell `qt4` sometimes)
-  optPyqt4 = shouldUsePkg pyqt4;
-  optPythonDBus = shouldUsePkg dbus-python;
-  optXdg_utils = shouldUsePkg xdg_utils;
-
   PYDIR="$out/lib/${python.libPrefix}/site-packages";
+  BINDIR = if mixerOnly then "$out/bin" else "$bin/bin";
   SCONS_OPTIONS = ''
       PREFIX=$out \
       PYPKGDIR=${PYDIR} \
@@ -30,13 +24,14 @@ let
       SERIALIZE_USE_EXPAT=True \
       BUILD_TESTS=False \
       UDEVDIR=$out/lib/udev/rules.d \
-      BINDIR=$bin/bin \
+      BINDIR=${BINDIR} \
       INCLUDEDIR=$dev/include \
-      BUILD_MIXER=${if libOnly then "False" else "True"} \
+      WILL_DEAL_WITH_XDG_MYSELF=True \
+      BUILD_MIXER=${if mixerOnly then "True" else "False"} \
   '';
 in
 stdenv.mkDerivation rec {
-  name = "ffado-${version}";
+  name = "ffado-${if mixerOnly then "mixer" else "core"}-${version}";
   version = "2.4.0";
 
   src = fetchurl {
@@ -44,14 +39,14 @@ stdenv.mkDerivation rec {
     sha256 = "14rprlcd0gpvg9kljh0zzjzd2rc9hbqqpjidshxxjvvfh4r00f4f";
   };
 
-  outputs = [ "out" "bin" "dev" ];
+  outputs = if mixerOnly then [ "out" ] else [ "out" "bin" "dev" ];
 
   nativeBuildInputs = [ scons pkgconfig which makeWrapper python ];
 
   buildInputs = [
     expat libraw1394 libconfig libavc1394 libiec61883 dbus dbus_cplusplus libxmlxx
-  ] ++ stdenv.lib.optionals (!libOnly) [
-    optXdg_utils
+  ] ++ stdenv.lib.optionals mixerOnly [
+    pyqt4 dbus-python
   ];
 
   postPatch = ''
@@ -67,6 +62,9 @@ stdenv.mkDerivation rec {
     sed -i -e '1i #include <stdlib.h>' \
       -e '1i #include "version.h"' \
       src/libutil/serialize_expat.cpp
+  '' + stdenv.lib.optionalString mixerOnly ''
+    sed 's!dirs=subdirs!dirs=["support/mixer-qt4"]!' -i SConstruct
+    sed "/env.Install/ d" -i SConstruct
   '';
 
   preConfigure = ''
@@ -79,13 +77,10 @@ stdenv.mkDerivation rec {
   '';
 
   installPhase = ''
-    scons ${SCONS_OPTIONS} install
-  '' + stdenv.lib.optionalString (!libOnly && optPyqt4 != null && optPythonDBus != null) ''
+    scons ${SCONS_OPTIONS} ${if mixerOnly then "${BINDIR} ${PYDIR}" else "install"}
+  '' + stdenv.lib.optionalString mixerOnly ''
     wrapProgram $out/bin/ffado-mixer --prefix PYTHONPATH : \
-      $PYTHONPATH:${PYDIR}:${optPyqt4}/$LIBSUFFIX:${optPythonDBus}/$LIBSUFFIX:
-
-    wrapProgram $out/bin/ffado-diag --prefix PYTHONPATH : \
-      $PYTHONPATH:${PYDIR}:$out/share/libffado/python:${optPyqt4}/$LIBSUFFIX:${optPythonDBus}/$LIBSUFFIX:
+      $PYTHONPATH:${PYDIR}:${pyqt4}/$LIBSUFFIX:${dbus-python}/$LIBSUFFIX:
    '';
 
   meta = with stdenv.lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1d99c138972c..212084cafa8e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13372,8 +13372,10 @@ with pkgs;
 
   fatrace = callPackage ../os-specific/linux/fatrace { };
 
-  ffado = callPackage ../os-specific/linux/ffado {
+  ffado = callPackage ../os-specific/linux/ffado { };
+  ffado-mixer = callPackage ../os-specific/linux/ffado {
     inherit (python2Packages) python pyqt4 dbus-python;
+    mixerOnly = true;
   };
 
   fbterm = callPackage ../os-specific/linux/fbterm { };
