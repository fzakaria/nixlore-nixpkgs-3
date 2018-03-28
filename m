From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] qgis: add 3.0.1.
Date: Wed, 28 Mar 2018 23:10:51 +0000
Message-ID: <38022.patch.73ca16cedacd@nixpkgs.nixlore.dev>
In-Reply-To: <38022@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022/commits/73ca16cedacdace146aeeb4de8aebe7184b56329
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/gis/qgis/3.0.nix            | 51 +++++++++++++++++++
 pkgs/applications/gis/qgis/wrapped.nix        | 43 ++++++++++++++++
 .../python-modules/OWSLib/default.nix         |  1 +
 pkgs/top-level/all-packages.nix               | 10 +++-
 4 files changed, 104 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/applications/gis/qgis/3.0.nix
 create mode 100644 pkgs/applications/gis/qgis/wrapped.nix

diff --git a/pkgs/applications/gis/qgis/3.0.nix b/pkgs/applications/gis/qgis/3.0.nix
new file mode 100644
index 000000000000..f31297670748
--- /dev/null
+++ b/pkgs/applications/gis/qgis/3.0.nix
@@ -0,0 +1,51 @@
+{ stdenv, lib, fetchurl, cmake, ninja, flex, bison, proj, geos, xlibsWrapper, sqlite, gsl
+, qwt, fcgi, python3Packages, libspatialindex, libspatialite, postgresql
+, txt2tags, openssl, libzip
+, qtbase, qtwebkit, qtsensors, qca-qt5, qtkeychain, qscintilla
+, withGrass ? true, grass
+}:
+with lib;
+let
+  pythonBuildInputs = with python3Packages;
+    [ python3Packages.qscintilla gdal jinja2 numpy psycopg2
+      chardet dateutil pyyaml pytz requests urllib3 pygments pyqt5 sip OWSLib six ];
+in stdenv.mkDerivation rec {
+  version = "3.0.1";
+  name = "qgis-unwrapped-${version}";
+
+  src = fetchurl {
+    url = "http://qgis.org/downloads/qgis-${version}.tar.bz2";
+    sha256 = "1m24kjl784csbv0dgx1wbdwg8r92cpc1j718aaw85p7vgicm8acy";
+  };
+
+  inherit pythonBuildInputs;
+
+  buildInputs = [ flex openssl bison proj geos xlibsWrapper sqlite gsl qwt
+    fcgi libspatialindex libspatialite postgresql txt2tags libzip
+    qtbase qtwebkit qtsensors qca-qt5 qtkeychain qscintilla ] ++
+    (stdenv.lib.optional withGrass grass) ++ pythonBuildInputs;
+
+  nativeBuildInputs = [ cmake ninja ];
+
+  # Force this pyqt_sip_dir variable to point to the sip dir in PyQt5
+  #
+  # TODO: Correct PyQt5 to provide the expected directory and fix
+  # build to use PYQT5_SIP_DIR consistently.
+  postPatch = ''
+    substituteInPlace cmake/FindPyQt5.py \
+      --replace 'pyqtcfg.pyqt_sip_dir' '"${python3Packages.pyqt5}/share/sip/PyQt5"'
+  '';
+
+  cmakeFlags = [ "-DPYQT5_SIP_DIR=${python3Packages.pyqt5}/share/sip/PyQt5"
+                 "-DQSCI_SIP_DIR=${python3Packages.qscintilla}/share/sip/PyQt5"
+                 "-DCMAKE_SKIP_BUILD_RPATH=OFF" ] ++
+            stdenv.lib.optional withGrass "-DGRASS_PREFIX7=${grass}/${grass.name}";
+
+  meta = {
+    description = "User friendly Open Source Geographic Information System";
+    homepage = http://www.qgis.org;
+    license = stdenv.lib.licenses.gpl2Plus;
+    platforms = with stdenv.lib.platforms; linux;
+    maintainers = with stdenv.lib.maintainers; [viric];
+  };
+}
diff --git a/pkgs/applications/gis/qgis/wrapped.nix b/pkgs/applications/gis/qgis/wrapped.nix
new file mode 100644
index 000000000000..13cb5088b12a
--- /dev/null
+++ b/pkgs/applications/gis/qgis/wrapped.nix
@@ -0,0 +1,43 @@
+{ stdenv, lib, fetchurl, openssl, python3Packages, makeWrapper, symlinkJoin
+, qgis3-unwrapped
+}:
+with lib;
+symlinkJoin rec {
+  inherit (qgis3-unwrapped) version;
+  name = "qgis-${version}";
+
+  paths = [ qgis3-unwrapped ];
+
+  nativeBuildInputs = [ makeWrapper python3Packages.wrapPython ];
+
+  # extend to add to the python environment of QGIS without rebuilding QGIS application.
+  pythonInputs = qgis3-unwrapped.pythonBuildInputs;
+
+  # use the source archive directly to avoid rebuilding when changing qgis distro
+  inherit (qgis3-unwrapped) src;
+
+  postBuild = ''
+    unpackPhase
+
+    buildPythonPath "$pythonInputs"
+
+    wrapProgram $out/bin/qgis \
+      --prefix PATH : $program_PATH \
+      --set PYTHONPATH $program_PYTHONPATH
+
+    # desktop link
+    mkdir -p $out/share/applications
+
+    sed "/^Exec=/c\Exec=$out/bin/qgis" \
+      < $sourceRoot/debian/qgis.desktop \
+      > $out/share/applications/qgis.desktop
+
+    # mime types
+    mkdir -p $out/share/mime/packages
+    cp $sourceRoot/debian/qgis.xml $out/share/mime/packages
+
+    # vector icon
+    mkdir -p $out/share/icons/hicolor/scalable/apps
+    cp $sourceRoot/images/icons/qgis_icon.svg $out/share/icons/hicolor/scalable/apps/qgis.svg
+  '';
+}
diff --git a/pkgs/development/python-modules/OWSLib/default.nix b/pkgs/development/python-modules/OWSLib/default.nix
index 408e6a502caa..4572f1f407b8 100644
--- a/pkgs/development/python-modules/OWSLib/default.nix
+++ b/pkgs/development/python-modules/OWSLib/default.nix
@@ -24,6 +24,7 @@ buildPythonPackage rec {
   buildInputs = [ dateutil pep8 pillow pyproj pytz requests tox ];
   checkInputs = [ pytest pytestcov ];
 
+  # test runner finds no tests and fails build with no displayed error.
   doCheck = false;
 
   meta = with lib; {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 79145b7f996e..7dfc58150a1e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17342,7 +17342,15 @@ with pkgs;
 
   qemu-riscv = callPackage ../applications/virtualization/qemu/riscv.nix {};
 
-  qgis = callPackage ../applications/gis/qgis {};
+  qgis3-unwrapped = libsForQt5.callPackage ../applications/gis/qgis/3.0.nix {
+    postgresql = postgresql100;
+  };
+
+  qgis3 = callPackage ../applications/gis/qgis/wrapped.nix {};
+
+  qgis2 = callPackage ../applications/gis/qgis {};
+
+  qgis = qgis2;
 
   qgroundcontrol = libsForQt5.callPackage ../applications/science/robotics/qgroundcontrol { };
 
