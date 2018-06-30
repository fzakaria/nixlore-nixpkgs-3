From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mxnet: 1.1.0 -> 1.2.0
Date: Sat, 30 Jun 2018 08:19:08 +0000
Message-ID: <42807.patch.344b2ac638b9@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807/commits/344b2ac638b957059d1a326b8ac043b5a170e488
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/math/mxnet/default.nix            | 20 ++++++-----
 .../python-modules/mxnet/default.nix          | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            | 20 ++---------
 3 files changed, 46 insertions(+), 27 deletions(-)
 create mode 100644 pkgs/development/python-modules/mxnet/default.nix

diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
index ce9c214b3f0c..9bea23be8224 100644
--- a/pkgs/applications/science/math/mxnet/default.nix
+++ b/pkgs/applications/science/math/mxnet/default.nix
@@ -1,40 +1,42 @@
 { stdenv, lib, fetchgit, cmake
-, opencv, gtest, openblas, liblapack
+, opencv, gtest, openblas
 , cudaSupport ? false, cudatoolkit, nvidia_x11
 , cudnnSupport ? false, cudnn
+, perl
 }:
 
 assert cudnnSupport -> cudaSupport;
 
 stdenv.mkDerivation rec {
   name = "mxnet-${version}";
-  version = "1.1.0";
+  version = "1.2.0";
 
   # Submodules needed
   src = fetchgit {
     url = "https://github.com/apache/incubator-mxnet";
     rev = "refs/tags/${version}";
-    sha256 = "1qgns0c70a1gfyil96h17ms736nwdkp9kv496gvs9pkzqzvr6cpz";
+    sha256 = "07i0cfvhhh5aw1rgazq8n5ick2hfagafp55vj5l5dk8j0xk47lv5";
   };
 
   nativeBuildInputs = [ cmake ];
 
-  buildInputs = [ opencv gtest openblas liblapack ]
+  buildInputs = [ opencv gtest openblas perl ]
               ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
               ++ lib.optional cudnnSupport cudnn;
 
+  preBuild = ''
+    substituteInPlace 3rdparty/mkldnn/tests/CMakeFiles/test_c_symbols-c.dir/build.make\
+      --replace "/bin/bash" "${stdenv.shell}"
+  '';
+
   cmakeFlags =
+    ["-DUSE_LAPACK=ON"] ++
     (if cudaSupport then [
       "-DCUDA_ARCH_NAME=All"
       "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
     ] else [ "-DUSE_CUDA=OFF" ])
     ++ lib.optional (!cudnnSupport) "-DUSE_CUDNN=OFF";
 
-  installPhase = ''
-    install -Dm755 libmxnet.so $out/lib/libmxnet.so
-    cp -r ../include $out
-  '';
-
   enableParallelBuilding = true;
 
   meta = with stdenv.lib; {
diff --git a/pkgs/development/python-modules/mxnet/default.nix b/pkgs/development/python-modules/mxnet/default.nix
new file mode 100644
index 000000000000..ef7b26912a64
--- /dev/null
+++ b/pkgs/development/python-modules/mxnet/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, lib
+, buildPythonPackage
+, requests
+, numpy
+, graphviz
+, onnx
+, mxnet
+, python
+, isPy3k
+}:
+
+buildPythonPackage rec {
+  inherit (mxnet) name version src meta;
+
+  propagatedBuildInputs = [ mxnet requests numpy graphviz onnx ];
+
+  LD_LIBRARY_PATH = lib.makeLibraryPath [ mxnet ];
+
+  sourceRoot = "python";
+
+  # NOTE: We weaken requests requirenments to avoid backporting to
+  # requests-2.18. Newer version should not cause problems, according the
+  # changelog. See https://github.com/requests/requests/blob/master/HISTORY.rst
+  postPatch = ''
+    sed -i 's/requests<2.19.0,>=2.18.4/requests<2.20.0,>=2.18.4/g' setup.py
+  '';
+
+  postInstall = ''
+    rm -rf $out/mxnet
+    ln -s ${mxnet}/lib/libmxnet.so $out/${python.sitePackages}/mxnet
+  '';
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed72ffbd1bbb..a77a9bc427b3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1747,24 +1747,8 @@ in {
 
   mpyq = callPackage ../development/python-modules/mpyq { };
 
-  mxnet = buildPythonPackage rec {
-    inherit (pkgs.mxnet) name version src meta;
-
-    buildInputs = [ pkgs.mxnet ];
-    propagatedBuildInputs = with self; [ requests numpy graphviz ];
-
-    LD_LIBRARY_PATH = makeLibraryPath [ pkgs.mxnet ];
-
-    doCheck = !isPy3k;
-
-    preConfigure = ''
-      cd python
-    '';
-
-    postInstall = ''
-      rm -rf $out/mxnet
-      ln -s ${pkgs.mxnet}/lib/libmxnet.so $out/${python.sitePackages}/mxnet
-    '';
+  mxnet = callPackage ../development/python-modules/mxnet {
+    inherit (pkgs) mxnet;
   };
 
   parsy = callPackage ../development/python-modules/parsy { };
