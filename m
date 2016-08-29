From: "Matthew O'Gorman" <mog@rldn.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] newpkg: wspr 4.0
Date: Mon, 29 Aug 2016 04:11:22 +0000
Message-ID: <18077.patch.7c7041ff70c1@nixpkgs.nixlore.dev>
In-Reply-To: <18077@nixpkgs.nixlore.dev>
References: <18077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18077/commits/7c7041ff70c135454f030bbc0de6b46587e6d290
X-GitHub-Login: mogorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/wspr/default.nix | 57 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 +
 pkgs/top-level/python-packages.nix      | 16 +++++++
 3 files changed, 75 insertions(+)
 create mode 100644 pkgs/applications/misc/wspr/default.nix

diff --git a/pkgs/applications/misc/wspr/default.nix b/pkgs/applications/misc/wspr/default.nix
new file mode 100644
index 000000000000..84cb326ef984
--- /dev/null
+++ b/pkgs/applications/misc/wspr/default.nix
@@ -0,0 +1,57 @@
+{ stdenv, fetchFromGitHub, pkgconfig, gfortran, portaudio
+, pythonFull, swig2, pythonPackages, fftwFloat, libsamplerate, tk
+
+}:
+
+stdenv.mkDerivation rec {
+  name = "wspr-${version}";
+  version = "4.0";
+
+  buildInputs = [ pkgconfig gfortran portaudio fftwFloat libsamplerate tk pythonFull (with pythonPackages; [ numpy tkinter pmw pillow ])];
+
+#  propagatedBuildInputs = [
+#    numpy scipy matplotlib
+#  ];
+
+  propagatedBuildInputs = [
+    pythonPackages.tkinter
+    pythonPackages.pmw
+    pythonPackages.numpy
+    pythonPackages.pillow
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jj1bdx";
+    repo = "wspr";
+    rev = "78cf9932e75446e0a8face90570674cf5ddad9f4";
+    sha256 = "0fxip023cgq3223ahr17fnmxqmjb9iy994xjbfvf69g5jwqjnprp";
+  };
+
+  configureFlags = [ "--with-portaudio-include-dir=${portaudio}/include --with-portaudio-lib-dir=${portaudio}/lib" ];
+ 
+  installPhase = ''
+    rm -rf  build
+    grep -rl Numeric . | xargs sed -i 's/Numeric/numpy/'
+    grep -rl "import Image, ImageDraw" . | xargs sed -i 's/import Image, ImageDraw/from PIL import Image, ImageDraw/'
+    grep -rl "import Image, ImageTk, ImageDraw" . | xargs sed -i 's/import Image, ImageTk, ImageDraw/from PIL import Image, ImageTk, ImageDraw/'
+    ${pythonFull}/bin/${pythonFull.executable} setup.py install --prefix=$out
+    cp -a WsprModNoGui $out/lib/${pythonFull.libPrefix}/site-packages/
+    cp wspr_nogui.py $out/bin/
+    cp tkrep.py $out/bin/
+    echo "#!/bin/sh" > $out/bin/wspr
+    echo "LD_LIBRARY_PATH=$out/lib \\" >> $out/bin/wspr
+    echo PYTHONPATH=$PYTHONPATH:${pythonPackages.pillow}/lib/${pythonFull.libPrefix}/site-packages:$(toPythonPath "$out") \\ >> $out/bin/wspr
+    echo "${pythonFull}/bin/${pythonFull.executable} -O $out/bin/wspr.py" >> $out/bin/wspr
+    chmod +x $out/bin/wspr
+    chmod -x $out/bin/wspr.py
+  '';
+
+
+  meta = with stdenv.lib; {
+    description = "WSPR generator";
+    homepage = https://github.com/jj1bdx/wspr;
+    license = licenses.gpl2Plus;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.mog ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b66f7f48e37..9918bfdfb59d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17623,6 +17623,8 @@ in
 
   wraith = callPackage ../applications/networking/irc/wraith { };
 
+  wspr = callPackage ../applications/misc/wspr { };
+
   wxmupen64plus = callPackage ../misc/emulators/wxmupen64plus { };
 
   wxsqlite3 = callPackage ../development/libraries/wxsqlite3 {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 26e2867de81a..0ce764a47ca3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -29934,4 +29934,20 @@ in modules // {
     };
   };
 
+  pmw = buildPythonPackage rec {
+    name = "Pmw-${version}";
+    version = "2.0.1";
+
+    meta = {
+      description = "Pmw toolkit for building widgets.";
+      homepage    = "http://sourceforge.net/projects/pmw";
+      license     = licenses.bsd2;
+      maintainers = with maintainers; [ mog ];
+    };
+
+    src = pkgs.fetchurl {
+      url = "mirror://pypi/p/pmw/${name}.tar.gz";
+      sha256 = "080iml3868nxniyn56kcwnbghm10j7fw74a5nj0s19sm4zsji78b";
+    };
+  };
 }
