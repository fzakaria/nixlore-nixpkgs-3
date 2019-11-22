From: "Dmitry Olyenyov" <dmitry.olyenyov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] netgen-mesher: init at version 6.2.2004
Date: Fri, 22 Nov 2019 19:45:59 +0000
Message-ID: <73932.patch.25ec68c87480@nixpkgs.nixlore.dev>
In-Reply-To: <73932@nixpkgs.nixlore.dev>
References: <73932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73932/commits/25ec68c874806fde415df36f7401f1363e751032
X-GitHub-Login: Dema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #49532
---
 .../geometry/netgen-mesher/default.nix        | 37 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/applications/science/geometry/netgen-mesher/default.nix

diff --git a/pkgs/applications/science/geometry/netgen-mesher/default.nix b/pkgs/applications/science/geometry/netgen-mesher/default.nix
new file mode 100644
index 000000000000..9fedfc4f69f0
--- /dev/null
+++ b/pkgs/applications/science/geometry/netgen-mesher/default.nix
@@ -0,0 +1,37 @@
+{ stdenv, opencascade, fetchFromGitHub, cmake, python3, tcl, tk, libjpeg, zlib, mesa, libGLU, xorg, ffmpeg }:
+
+
+stdenv.mkDerivation rec {
+  pname = "netgen-mesher";
+
+  version = "6.2.2004";
+
+  src = fetchFromGitHub {
+    owner = "NGSolve";
+    repo = "netgen";
+    rev = "v${version}";
+    # pybind11 is a submodule
+    fetchSubmodules = true;
+    sha256 = "05s982z1s3rny20cafwbrr7n1z0ql7czq97zs75hgqwrbldfij5y";
+  };
+
+  enableParallelBuilding = true;
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ python3 tcl tk libjpeg ffmpeg zlib mesa libGLU xorg.libXmu opencascade ];
+
+  cmakeFlags = [
+    "-DUSE_JPEG=ON"
+    "-DUSE_MPEG=ON"
+    "-DUSE_OCC=ON"
+    "-DOCC_INCLUDE_DIR=${opencascade}/include/oce"
+  ];
+
+  meta = {
+    description = "An automatic 3d tetrahedral mesh generator";
+    homepage = "https://sourceforge.net/projects/netgen-mesher/";
+    license = stdenv.lib.licenses.lgpl21;
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 59035a5eb166..5f273e023e36 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -24240,6 +24240,8 @@ in
   tetgen = callPackage ../applications/science/geometry/tetgen { }; # AGPL3+
   tetgen_1_4 = callPackage ../applications/science/geometry/tetgen/1.4.nix { }; # MIT
 
+  netgen-mesher = callPackage ../applications/science/geometry/netgen-mesher { };
+
   ### SCIENCE/BENCHMARK
 
   papi = callPackage ../development/libraries/science/benchmark/papi { };
