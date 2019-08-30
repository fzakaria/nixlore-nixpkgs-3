From: "Alexander Lebedev" <lebastr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] colmap: init at 3.5
Date: Fri, 30 Aug 2019 12:01:10 +0000
Message-ID: <67759.patch.b3c6a3bd8ed4@nixpkgs.nixlore.dev>
In-Reply-To: <67759@nixpkgs.nixlore.dev>
References: <67759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67759/commits/b3c6a3bd8ed42a001952c36a8a56002ae70ff612
X-GitHub-Login: lebastr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/misc/colmap/default.nix           | 33 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  3 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/applications/science/misc/colmap/default.nix

diff --git a/pkgs/applications/science/misc/colmap/default.nix b/pkgs/applications/science/misc/colmap/default.nix
new file mode 100644
index 000000000000..d488125a9f2f
--- /dev/null
+++ b/pkgs/applications/science/misc/colmap/default.nix
@@ -0,0 +1,33 @@
+{ stdenv, lib, fetchFromGitHub, cmake, boost, ceres-solver, eigen,
+  freeimage, glog, libGLU, glew, qt5,
+  cudaSupport ? false, cudatoolkit ? null }:
+
+assert !cudaSupport || cudatoolkit != null;
+
+let boost_static = boost.override {enableStatic = true; };
+in 
+stdenv.mkDerivation rec {
+  version = "3.5";
+  name = "colmap-" + version;
+  src = fetchFromGitHub {
+     owner = "colmap";
+     repo = "colmap";
+     rev = version;
+     sha256 = "1vnb62p0y2bnga173wmjs0lnyqdjikv0fkcxjzxm8187khk2lly8";
+  };
+  
+  buildInputs = [ boost_static ceres-solver eigen freeimage
+                  glog libGLU glew
+		  qt5.qtbase ] ++
+		  lib.optionals cudaSupport [ cudatoolkit ];
+
+  nativeBuildInputs = [ cmake ];
+
+  meta = with stdenv.lib; {
+    description = "COLMAP is a general-purpose Structure-from-Motion (SfM) and Multi-View Stereo (MVS) pipeline with a graphical and command-line interface.";
+    homepage = https://colmap.github.io/index.html;
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = with maintainers; [ lebastr ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d04329080ede..203690b55a4e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7371,6 +7371,9 @@ in
 
   colm = callPackage ../development/compilers/colm { };
 
+  colmap = callPackage ../applications/science/misc/colmap { };
+  colmapWithCuda = colmap.override { cudaSupport = true; };
+
   chickenPackages_4 = callPackage ../development/compilers/chicken/4 { };
   chickenPackages_5 = callPackage ../development/compilers/chicken/5 { };
   chickenPackages = chickenPackages_5;
