From: "Ashley Gillman" <ashley.gillman@csiro.au>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mrtrix3: Move from science/biology to science/imaging.
Date: Mon, 15 Jan 2018 08:06:45 +0000
Message-ID: <33892.patch.765efa3b53f2@nixpkgs.nixlore.dev>
In-Reply-To: <33892@nixpkgs.nixlore.dev>
References: <33892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33892/commits/765efa3b53f22bb8b24f8833fdf722f767caa81c
X-GitHub-Login: ashgillman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/mrtrix/default.nix        | 71 -------------------
 .../science/imaging/mrtrix/default.nix        | 71 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  6 +-
 3 files changed, 75 insertions(+), 73 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/mrtrix/default.nix
 create mode 100644 pkgs/applications/science/imaging/mrtrix/default.nix

diff --git a/pkgs/applications/science/biology/mrtrix/default.nix b/pkgs/applications/science/biology/mrtrix/default.nix
deleted file mode 100644
index abef8497f820..000000000000
--- a/pkgs/applications/science/biology/mrtrix/default.nix
+++ /dev/null
@@ -1,71 +0,0 @@
-{ stdenv
-, fetchFromGitHub
-, python2Packages
-, eigen
-, mesa
-, qmake
-, qtscript
-, qtsvg
-, x11
-, zlib
-}:
-
-stdenv.mkDerivation rec {
-  name = "MRtrix3-${version}";
-  version = "0.3.16";
-
-  src = fetchFromGitHub {
-    owner = "MRtrix3";
-    repo = "mrtrix3";
-    rev = "${version}";
-    sha256 = "1h2r1i6qs09cpb476cqwk5fcq7q2g4cqrzadavvf3bz66dr81ir8";
-  };
-
-  nativeBuildInputs = [
-    qmake
-  ];
-  buildInputs = [
-    python2Packages.python
-    python2Packages.numpy
-    eigen
-    mesa
-    qtscript
-    qtsvg
-    x11
-    zlib
-  ];
-
-  EIGEN_CFLAGS = "-isystem ${eigen}/include/eigen3";
-  dontAddPrefix = true;
-  configurePhase = ''
-    patchShebangs .
-    runHook preConfigure
-    LD=$CXX ./configure
-  '';
-  buildPhase = ''
-    if [ -z "$enableParallelBuilding" ]; then
-      export NUMBER_OF_PROCESSORS="1"
-    else
-      export NUMBER_OF_PROCESSORS="$NIX_BUILD_CORES"
-    fi
-    ./build
-  '';
-  enableParallelBuilding = false;
-  installPhase = ''
-    mkdir -p $out
-    mv release/{bin,lib} $out
-  '';
-
-  meta = with stdenv.lib; {
-    description = "Advanced tools for the analysis of diffusion MRI data";
-    longDescription = ''
-      MRtrix3 provides a set of tools to perform various types of diffusion
-      MRI analyses, from various forms of tractography through to
-      next-generation group-level analyses.
-    '';
-    homepage = http://www.mrtrix.org/;
-    license = licenses.mpl20;
-    maintainers = [ maintainers.ashgillman ];
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/applications/science/imaging/mrtrix/default.nix b/pkgs/applications/science/imaging/mrtrix/default.nix
new file mode 100644
index 000000000000..abef8497f820
--- /dev/null
+++ b/pkgs/applications/science/imaging/mrtrix/default.nix
@@ -0,0 +1,71 @@
+{ stdenv
+, fetchFromGitHub
+, python2Packages
+, eigen
+, mesa
+, qmake
+, qtscript
+, qtsvg
+, x11
+, zlib
+}:
+
+stdenv.mkDerivation rec {
+  name = "MRtrix3-${version}";
+  version = "0.3.16";
+
+  src = fetchFromGitHub {
+    owner = "MRtrix3";
+    repo = "mrtrix3";
+    rev = "${version}";
+    sha256 = "1h2r1i6qs09cpb476cqwk5fcq7q2g4cqrzadavvf3bz66dr81ir8";
+  };
+
+  nativeBuildInputs = [
+    qmake
+  ];
+  buildInputs = [
+    python2Packages.python
+    python2Packages.numpy
+    eigen
+    mesa
+    qtscript
+    qtsvg
+    x11
+    zlib
+  ];
+
+  EIGEN_CFLAGS = "-isystem ${eigen}/include/eigen3";
+  dontAddPrefix = true;
+  configurePhase = ''
+    patchShebangs .
+    runHook preConfigure
+    LD=$CXX ./configure
+  '';
+  buildPhase = ''
+    if [ -z "$enableParallelBuilding" ]; then
+      export NUMBER_OF_PROCESSORS="1"
+    else
+      export NUMBER_OF_PROCESSORS="$NIX_BUILD_CORES"
+    fi
+    ./build
+  '';
+  enableParallelBuilding = false;
+  installPhase = ''
+    mkdir -p $out
+    mv release/{bin,lib} $out
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Advanced tools for the analysis of diffusion MRI data";
+    longDescription = ''
+      MRtrix3 provides a set of tools to perform various types of diffusion
+      MRI analyses, from various forms of tractography through to
+      next-generation group-level analyses.
+    '';
+    homepage = http://www.mrtrix.org/;
+    license = licenses.mpl20;
+    maintainers = [ maintainers.ashgillman ];
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cf69b1d22c5d..6119e20eb0c2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18870,8 +18870,6 @@ with pkgs;
 
   mrbayes = callPackage ../applications/science/biology/mrbayes { };
 
-  mrtrix3 = qt5.callPackage ../applications/science/biology/mrtrix { };
-
   minc-tools = callPackage ../applications/science/biology/minc-tools { };
 
   ncbi_tools = callPackage ../applications/science/biology/ncbi-tools { };
@@ -18894,6 +18892,10 @@ with pkgs;
 
   bwa = callPackage ../applications/science/biology/bwa/default.nix { };
 
+  ### SCIENCE/IMAGING
+
+  mrtrix3 = qt5.callPackage ../applications/science/imaging/mrtrix { };
+
   ### SCIENCE/MACHINE LEARNING
 
   sc2-headless = callPackage ../applications/science/machine-learning/sc2-headless {
