From: "Ricardo Ardissone" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] scidavis: init at 1.14
Date: Thu, 25 Aug 2016 00:18:35 +0000
Message-ID: <17978.patch.12a39a787a10@nixpkgs.nixlore.dev>
In-Reply-To: <17978@nixpkgs.nixlore.dev>
References: <17978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17978/commits/12a39a787a10978fe33539700aa8829f48c86c98
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/scidavis/default.nix         | 30 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/science/math/scidavis/default.nix

diff --git a/pkgs/applications/science/math/scidavis/default.nix b/pkgs/applications/science/math/scidavis/default.nix
new file mode 100644
index 000000000000..96b6a32d47d1
--- /dev/null
+++ b/pkgs/applications/science/math/scidavis/default.nix
@@ -0,0 +1,30 @@
+{stdenv, fetchurl, qwt, gsl, qwtPlot3D, muparser, zlib, qt4, qmake4Hook, # python2Packages
+}:
+
+stdenv.mkDerivation rec {
+  version = "1.14";
+  name = "scidavis-${version}";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/scidavis/SciDAVis/${version}/scidavis-${version}.tar.gz";
+    sha256 = "0904dfz0ijgqvx216wy7qic2hhnm0inkmwi9484d1517sb0bdz55";
+  };
+
+#  qmakeFlags = "CONFIG+=python";
+
+  installFlags = "INSTALL_ROOT=$(out)";
+
+  postInstall = "mv $out/usr/* $out";
+
+  buildInputs = [
+     qwt gsl muparser qt4 zlib qmake4Hook qwtPlot3D
+ #    python2Packages.python python2Packages.sip python2Packages.pyqt4 #Support for python
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = http://scidavis.sourceforge.net/;
+    description = "A free application for Scientific Data Analysis and Visualization";
+    license = licenses.gpl2Plus;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 06ae5c2cc79f..1791612e835a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16894,6 +16894,8 @@ in
 
   scilab-bin = callPackage ../applications/science/math/scilab-bin {};
 
+  scidavis = callPackage ../applications/science/math/scidavis {};
+
   scotch = callPackage ../applications/science/math/scotch { };
 
   msieve = callPackage ../applications/science/math/msieve { };
