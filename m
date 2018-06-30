From: "Sergey Mironov" <grrwlf@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mxnet: rename math/mxnet to machine-learning/mxnet
Date: Sat, 30 Jun 2018 08:19:09 +0000
Message-ID: <42807.patch.4f1cfbead17d@nixpkgs.nixlore.dev>
In-Reply-To: <42807@nixpkgs.nixlore.dev>
References: <42807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42807/commits/4f1cfbead17d94f33884582e205a2fcd81c330fe
X-GitHub-Login: sergei-mironov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../machine-learning/mxnet/default.nix        | 49 +++++++++++++++++++
 .../science/math/mxnet/default.nix            | 49 -------------------
 pkgs/top-level/all-packages.nix               |  2 +-
 3 files changed, 50 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/applications/science/machine-learning/mxnet/default.nix
 delete mode 100644 pkgs/applications/science/math/mxnet/default.nix

diff --git a/pkgs/applications/science/machine-learning/mxnet/default.nix b/pkgs/applications/science/machine-learning/mxnet/default.nix
new file mode 100644
index 000000000000..9bea23be8224
--- /dev/null
+++ b/pkgs/applications/science/machine-learning/mxnet/default.nix
@@ -0,0 +1,49 @@
+{ stdenv, lib, fetchgit, cmake
+, opencv, gtest, openblas
+, cudaSupport ? false, cudatoolkit, nvidia_x11
+, cudnnSupport ? false, cudnn
+, perl
+}:
+
+assert cudnnSupport -> cudaSupport;
+
+stdenv.mkDerivation rec {
+  name = "mxnet-${version}";
+  version = "1.2.0";
+
+  # Submodules needed
+  src = fetchgit {
+    url = "https://github.com/apache/incubator-mxnet";
+    rev = "refs/tags/${version}";
+    sha256 = "07i0cfvhhh5aw1rgazq8n5ick2hfagafp55vj5l5dk8j0xk47lv5";
+  };
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [ opencv gtest openblas perl ]
+              ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
+              ++ lib.optional cudnnSupport cudnn;
+
+  preBuild = ''
+    substituteInPlace 3rdparty/mkldnn/tests/CMakeFiles/test_c_symbols-c.dir/build.make\
+      --replace "/bin/bash" "${stdenv.shell}"
+  '';
+
+  cmakeFlags =
+    ["-DUSE_LAPACK=ON"] ++
+    (if cudaSupport then [
+      "-DCUDA_ARCH_NAME=All"
+      "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
+    ] else [ "-DUSE_CUDA=OFF" ])
+    ++ lib.optional (!cudnnSupport) "-DUSE_CUDNN=OFF";
+
+  enableParallelBuilding = true;
+
+  meta = with stdenv.lib; {
+    description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
+    homepage = https://mxnet.incubator.apache.org/;
+    maintainers = with maintainers; [ abbradar ];
+    license = licenses.asl20;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/applications/science/math/mxnet/default.nix b/pkgs/applications/science/math/mxnet/default.nix
deleted file mode 100644
index 9bea23be8224..000000000000
--- a/pkgs/applications/science/math/mxnet/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ stdenv, lib, fetchgit, cmake
-, opencv, gtest, openblas
-, cudaSupport ? false, cudatoolkit, nvidia_x11
-, cudnnSupport ? false, cudnn
-, perl
-}:
-
-assert cudnnSupport -> cudaSupport;
-
-stdenv.mkDerivation rec {
-  name = "mxnet-${version}";
-  version = "1.2.0";
-
-  # Submodules needed
-  src = fetchgit {
-    url = "https://github.com/apache/incubator-mxnet";
-    rev = "refs/tags/${version}";
-    sha256 = "07i0cfvhhh5aw1rgazq8n5ick2hfagafp55vj5l5dk8j0xk47lv5";
-  };
-
-  nativeBuildInputs = [ cmake ];
-
-  buildInputs = [ opencv gtest openblas perl ]
-              ++ lib.optionals cudaSupport [ cudatoolkit nvidia_x11 ]
-              ++ lib.optional cudnnSupport cudnn;
-
-  preBuild = ''
-    substituteInPlace 3rdparty/mkldnn/tests/CMakeFiles/test_c_symbols-c.dir/build.make\
-      --replace "/bin/bash" "${stdenv.shell}"
-  '';
-
-  cmakeFlags =
-    ["-DUSE_LAPACK=ON"] ++
-    (if cudaSupport then [
-      "-DCUDA_ARCH_NAME=All"
-      "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
-    ] else [ "-DUSE_CUDA=OFF" ])
-    ++ lib.optional (!cudnnSupport) "-DUSE_CUDNN=OFF";
-
-  enableParallelBuilding = true;
-
-  meta = with stdenv.lib; {
-    description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
-    homepage = https://mxnet.incubator.apache.org/;
-    maintainers = with maintainers; [ abbradar ];
-    license = licenses.asl20;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6a25ec7c561f..cca52714364c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21086,7 +21086,7 @@ with pkgs;
     sbcl = null;
   };
 
-  mxnet = callPackage ../applications/science/math/mxnet rec {
+  mxnet = callPackage ../applications/science/machine-learning/mxnet rec {
     cudaSupport = config.cudaSupport or false;
     cudnnSupport = cudaSupport;
     inherit (linuxPackages) nvidia_x11;
