From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/35] gnss-sdr: Move from misc to radio
Date: Sat, 09 Feb 2019 15:13:32 +0000
Message-ID: <55483.patch.70662a43c959@nixpkgs.nixlore.dev>
In-Reply-To: <55483@nixpkgs.nixlore.dev>
References: <55483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55483/commits/70662a43c9593241e0ee09c13b98c345d22f3514
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gnss-sdr/default.nix  | 68 --------------------
 pkgs/applications/radio/gnss-sdr/default.nix | 68 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 +-
 3 files changed, 69 insertions(+), 69 deletions(-)
 delete mode 100644 pkgs/applications/misc/gnss-sdr/default.nix
 create mode 100644 pkgs/applications/radio/gnss-sdr/default.nix

diff --git a/pkgs/applications/misc/gnss-sdr/default.nix b/pkgs/applications/misc/gnss-sdr/default.nix
deleted file mode 100644
index 6cbdea8c6867..000000000000
--- a/pkgs/applications/misc/gnss-sdr/default.nix
+++ /dev/null
@@ -1,68 +0,0 @@
-{ stdenv, fetchFromGitHub
-, armadillo
-, boost
-, cmake
-, glog
-, gmock
-, openssl
-, google-gflags
-, gnuradio
-, orc
-, pkgconfig
-, pythonPackages
-, uhd
-}:
-
-stdenv.mkDerivation rec {
-  name = "gnss-sdr-${version}";
-  version = "0.0.9";
-
-  src = fetchFromGitHub {
-    owner = "gnss-sdr";
-    repo = "gnss-sdr";
-    rev = "v${version}";
-    sha256 = "0gis932ly3vk7d5qvznffp54pkmbw3m6v60mxjfdj5dd3r7vf975";
-  };
-
-  buildInputs = [
-    armadillo
-    boost.dev
-    cmake
-    glog
-    gmock
-    openssl.dev
-    google-gflags
-    gnuradio
-    orc
-    pkgconfig
-    pythonPackages.Mako
-
-    # UHD support is optional, but gnuradio is built with it, so there's
-    # nothing to be gained by leaving it out.
-    uhd
-  ];
-
-  enableParallelBuilding = true;
-
-  cmakeFlags = [
-    "-DGFlags_ROOT_DIR=${google-gflags}/lib"
-    "-DGLOG_INCLUDE_DIR=${glog}/include"
-    "-DENABLE_UNIT_TESTING=OFF"
-
-    # gnss-sdr doesn't truly depend on BLAS or LAPACK, as long as
-    # armadillo is built using both, so skip checking for them.
-    "-DBLAS=YES"
-    "-DLAPACK=YES"
-
-    # Similarly, it doesn't actually use gfortran despite checking for
-    # its presence.
-    "-DGFORTRAN=YES"
-  ];
-
-  meta = with stdenv.lib; {
-    description = "An open source Global Navigation Satellite Systems software-defined receiver";
-    homepage = https://gnss-sdr.org/;
-    license = licenses.gpl3Plus;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/applications/radio/gnss-sdr/default.nix b/pkgs/applications/radio/gnss-sdr/default.nix
new file mode 100644
index 000000000000..6cbdea8c6867
--- /dev/null
+++ b/pkgs/applications/radio/gnss-sdr/default.nix
@@ -0,0 +1,68 @@
+{ stdenv, fetchFromGitHub
+, armadillo
+, boost
+, cmake
+, glog
+, gmock
+, openssl
+, google-gflags
+, gnuradio
+, orc
+, pkgconfig
+, pythonPackages
+, uhd
+}:
+
+stdenv.mkDerivation rec {
+  name = "gnss-sdr-${version}";
+  version = "0.0.9";
+
+  src = fetchFromGitHub {
+    owner = "gnss-sdr";
+    repo = "gnss-sdr";
+    rev = "v${version}";
+    sha256 = "0gis932ly3vk7d5qvznffp54pkmbw3m6v60mxjfdj5dd3r7vf975";
+  };
+
+  buildInputs = [
+    armadillo
+    boost.dev
+    cmake
+    glog
+    gmock
+    openssl.dev
+    google-gflags
+    gnuradio
+    orc
+    pkgconfig
+    pythonPackages.Mako
+
+    # UHD support is optional, but gnuradio is built with it, so there's
+    # nothing to be gained by leaving it out.
+    uhd
+  ];
+
+  enableParallelBuilding = true;
+
+  cmakeFlags = [
+    "-DGFlags_ROOT_DIR=${google-gflags}/lib"
+    "-DGLOG_INCLUDE_DIR=${glog}/include"
+    "-DENABLE_UNIT_TESTING=OFF"
+
+    # gnss-sdr doesn't truly depend on BLAS or LAPACK, as long as
+    # armadillo is built using both, so skip checking for them.
+    "-DBLAS=YES"
+    "-DLAPACK=YES"
+
+    # Similarly, it doesn't actually use gfortran despite checking for
+    # its presence.
+    "-DGFORTRAN=YES"
+  ];
+
+  meta = with stdenv.lib; {
+    description = "An open source Global Navigation Satellite Systems software-defined receiver";
+    homepage = https://gnss-sdr.org/;
+    license = licenses.gpl3Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3bc2ec4fb513..862bd236a20e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17072,7 +17072,7 @@ in
 
   gksu = callPackage ../applications/misc/gksu { };
 
-  gnss-sdr = callPackage ../applications/misc/gnss-sdr { boost=boost166; };
+  gnss-sdr = callPackage ../applications/radio/gnss-sdr { boost=boost166; };
 
   gnuradio = callPackage ../applications/radio/gnuradio {
     inherit (python2Packages) cheetah lxml Mako matplotlib numpy python pyopengl pyqt4 scipy wxPython pygtk;
