From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rocmPackages_7.migraphx: namespace TensorFlow protobuf descriptors
Date: Sat, 19 Dec 2026 23:13:58 +0000
Message-ID: <604847.patch.9897390928bf@nixpkgs.nixlore.dev>
In-Reply-To: <604847@nixpkgs.nixlore.dev>
References: <604847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604847/commits/9897390928bf2d64b2626c7bd95ccf35c012657d
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

migraphx compiles its bundled TensorFlow .proto files with unqualified filenames (tensor_shape.proto, attr_value.proto, etc.) and package tensorflow against the shared libprotobuf.so. Because libmigraphx_c.so unconditionally links libmigraphx_tf.so, loading MIGraphX (for example via the ONNX Runtime MIGraphX EP in immich-ml or darktable/G'MIC) into any process that also loads libopencv_dnn.so or libtensorflow_framework.so aborts during dlopen with:

  File already exists in database: tensor_shape.proto
  Check failed: GeneratedDatabase()->Add(encoded_file_descriptor, size)

Prefix src/tf/*.proto with migraphx_tf_ and rename package tensorflow to tensorflow_for_migraphx (matching src/onnx's onnx_for_migraphx pattern), aliasing namespace tensorflow = tensorflow_for_migraphx inside migraphx::tf::tf_parser.hpp. Add a passthru.tests.opencv-dnn-coexistence test verifying libopencv_dnn.so and libmigraphx_c.so.3 load together in one process.

Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/5089
---
 .../rocm-modules/7/migraphx/default.nix       | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/development/rocm-modules/7/migraphx/default.nix b/pkgs/development/rocm-modules/7/migraphx/default.nix
index dfa8bd5ea457..278158ba31fd 100644
--- a/pkgs/development/rocm-modules/7/migraphx/default.nix
+++ b/pkgs/development/rocm-modules/7/migraphx/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   callPackage,
+  runCommand,
   fetchFromGitHub,
   rocmUpdateScript,
   pkg-config,
@@ -32,6 +33,7 @@
   docutils,
   ghostscript,
   python3Packages,
+  opencv4,
   writableTmpDirAsHomeHook,
   buildDocs ? false,
   buildTests ? false,
@@ -161,6 +163,28 @@ stdenv.mkDerivation (finalAttrs: {
     # which has values >127
     substituteInPlace src/targets/gpu/kernels/include/migraphx/kernels/bit.hpp \
       --replace-fail "// popcount(~(x | −x))" "// popcount(~(x | -x))"
+
+    # Namespace TensorFlow .proto filenames and package so libmigraphx_tf.so does
+    # not collide with libopencv_dnn.so (duplicate tensor_shape.proto, etc.) or
+    # libtensorflow_framework.so (duplicate tensorflow.TensorShapeProto) in the
+    # shared libprotobuf DescriptorPool::GeneratedDatabase().
+    # https://github.com/ROCm/AMDMIGraphX/issues/5089
+    for proto in src/tf/*.proto; do
+      base=$(basename "$proto")
+      mv "$proto" "src/tf/migraphx_tf_$base"
+    done
+    sed -i -E 's/^([[:space:]]+)([a-z_]+\.proto)$/\1migraphx_tf_\2/' src/tf/CMakeLists.txt
+    grep -Fq "migraphx_tf_tensor_shape.proto" src/tf/CMakeLists.txt
+    for proto in src/tf/migraphx_tf_*.proto; do
+      substituteInPlace "$proto" \
+        --replace-fail "package tensorflow;" "package tensorflow_for_migraphx;"
+      sed -i -E 's|^import "([^"]+\.proto)";|import "migraphx_tf_\1";|' "$proto"
+    done
+    substituteInPlace src/tf/include/migraphx/tf/tf_parser.hpp \
+      --replace-fail "#include <graph.pb.h>" "#include <migraphx_tf_graph.pb.h>" \
+      --replace-fail "// namespace tf = tf_for_migraphx;" "namespace tensorflow = tensorflow_for_migraphx;"
+    substituteInPlace src/tf/tf_parser.cpp \
+      --replace-fail "#include <graph.pb.h>" "#include <migraphx_tf_graph.pb.h>"
   ''
   + lib.optionalString (!buildDocs) ''
     substituteInPlace CMakeLists.txt \
@@ -196,6 +220,14 @@ stdenv.mkDerivation (finalAttrs: {
       migraphx = finalAttrs.finalPackage;
     };
   };
+  passthru.tests.opencv-dnn-coexistence = runCommand "migraphx-opencv-dnn-coexistence" { } ''
+    ${python3Packages.python.interpreter} -c '
+    import ctypes
+    ctypes.CDLL("${opencv4}/lib/libopencv_dnn.so", mode=ctypes.RTLD_GLOBAL)
+    ctypes.CDLL("${finalAttrs.finalPackage}/lib/libmigraphx_c.so.3")
+    '
+    touch "$out"
+  '';
   passthru.updateScript = rocmUpdateScript { inherit finalAttrs; };
 
   meta = {
