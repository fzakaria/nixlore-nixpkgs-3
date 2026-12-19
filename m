From: "Ryan Yin" <xiaoyin_c@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] openvino: 2026.4.0 -> 2026.5.1
Date: Sat, 19 Dec 2026 09:47:49 +0000
Message-ID: <604585.patch.520fa8fcdaae@nixpkgs.nixlore.dev>
In-Reply-To: <604585@nixpkgs.nixlore.dev>
References: <604585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604585/commits/520fa8fcdaae39c74cd84ce9f138e6c75a8882e4
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openvinotoolkit/openvino/releases/tag/2026.5.1

Assisted-by: DeepSeek Harness (Muse-Glimmer-1.5-30B-Q4_K-vision, claude-fable-5-2)
---
 .../cpu-fix-per-ic-decompression-scales.patch | 270 ++++++++++++++++++
 pkgs/by-name/op/openvino/gcc-16-fix.patch     |  17 --
 pkgs/by-name/op/openvino/package.nix          |  11 +-
 3 files changed, 275 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/by-name/op/openvino/cpu-fix-per-ic-decompression-scales.patch
 delete mode 100644 pkgs/by-name/op/openvino/gcc-16-fix.patch

diff --git a/pkgs/by-name/op/openvino/cpu-fix-per-ic-decompression-scales.patch b/pkgs/by-name/op/openvino/cpu-fix-per-ic-decompression-scales.patch
new file mode 100644
index 000000000000..3597592cd4a4
--- /dev/null
+++ b/pkgs/by-name/op/openvino/cpu-fix-per-ic-decompression-scales.patch
@@ -0,0 +1,270 @@
+diff --git a/src/common/transformations/include/transformations/op_conversions/convert_fc_to_compressed.hpp b/src/common/transformations/include/transformations/op_conversions/convert_fc_to_compressed.hpp
+--- a/src/common/transformations/include/transformations/op_conversions/convert_fc_to_compressed.hpp
++++ b/src/common/transformations/include/transformations/op_conversions/convert_fc_to_compressed.hpp
+@@ -8,6 +8,7 @@
+ #include <tuple>
+ #include <vector>
+ 
++#include "openvino/core/shape.hpp"
+ #include "openvino/pass/matcher_pass.hpp"
+ #include "openvino/pass/pattern/matcher.hpp"
+ #include "ov_ops/fully_connected.hpp"
+@@ -26,6 +27,7 @@
+ public:
+     OPENVINO_MATCHER_PASS_RTTI("ConvertFullyConnectedToFullyConnectedCompressed");
+ 
++    // Arguments: compressed op candidate, IC, OC, decompression group size along IC
+     using SupportsPredicate =
+         std::function<bool(const std::shared_ptr<ov::op::internal::FullyConnected>&, size_t, size_t, size_t)>;
+ 
+@@ -55,4 +57,14 @@
+                                bool grouped,
+                                bool batched_weights,
+                                std::vector<std::shared_ptr<ov::Node>>& result_nodes);
++
++    /**
++     * @brief Returns the decompression group size along IC of processed scales,
++     * i.e. IC divided by the last scale dimension: IC for per-tensor and per-OC, IC / n_groups for grouped,
++     * 1 for per-IC.
++     *
++     * @param ic Number of input channels
++     * @param processed_scale_shape Shape of the decompression scale returned by process_compressed_weights
++     */
++    static size_t get_ic_group_size(size_t ic, const ov::Shape& processed_scale_shape);
+ };
+diff --git a/src/common/transformations/include/transformations/op_conversions/convert_gather_matmul_to_compressed.hpp b/src/common/transformations/include/transformations/op_conversions/convert_gather_matmul_to_compressed.hpp
+--- a/src/common/transformations/include/transformations/op_conversions/convert_gather_matmul_to_compressed.hpp
++++ b/src/common/transformations/include/transformations/op_conversions/convert_gather_matmul_to_compressed.hpp
+@@ -56,6 +56,7 @@
+ public:
+     OPENVINO_MATCHER_PASS_RTTI("ConvertGatherMatmulToGatherMatmulCompressed");
+ 
++    // Arguments: compressed op candidate, IC, OC, decompression group size along IC
+     using SupportsPredicate =
+         std::function<bool(const std::shared_ptr<ov::op::internal::GatherMatmulCompressed>&, size_t, size_t, size_t)>;
+ 
+diff --git a/src/common/transformations/src/transformations/op_conversions/convert_fc_to_compressed.cpp b/src/common/transformations/src/transformations/op_conversions/convert_fc_to_compressed.cpp
+--- a/src/common/transformations/src/transformations/op_conversions/convert_fc_to_compressed.cpp
++++ b/src/common/transformations/src/transformations/op_conversions/convert_fc_to_compressed.cpp
+@@ -9,6 +9,7 @@
+ 
+ #include "openvino/core/graph_util.hpp"
+ #include "openvino/core/rt_info.hpp"
++#include "openvino/core/shape.hpp"
+ #include "openvino/core/type/element_type.hpp"
+ #include "openvino/op/constant.hpp"
+ #include "openvino/op/convert.hpp"
+@@ -168,6 +169,11 @@
+     return std::make_tuple(fc_input_b, fc_input_scale, fc_input_zp);
+ }
+ 
++size_t ConvertFullyConnectedToFullyConnectedCompressed::get_ic_group_size(size_t ic,
++                                                                          const ov::Shape& processed_scale_shape) {
++    return ov::shape_size(processed_scale_shape) <= 1 ? ic : ic / processed_scale_shape.back();
++}
++
+ ConvertFullyConnectedToFullyConnectedCompressed::ConvertFullyConnectedToFullyConnectedCompressed(
+     const std::vector<ov::element::Type>& supported_activation_types,
+     const std::vector<ov::element::Type>& supported_weights_types,
+@@ -210,7 +216,7 @@
+ 
+         const size_t IC = *(weights_shape.rbegin());
+         const size_t OC = *(weights_shape.rbegin() + 1);
+-        const size_t G = grouped ? (has_transpose ? *(scale_shape.rbegin() + 2) : *(scale_shape.rbegin() + 1)) : 1;
++        const size_t group_size = get_ic_group_size(IC, fc_input_scale->get_output_shape(0));
+         // The flags are not copyable and are needed by supports_config
+         if (ov::is_conversion_disabled(fc, element::f16)) {
+             ov::disable_conversion(new_fc, element::f16);
+@@ -218,7 +224,7 @@
+         if (ov::is_conversion_disabled(fc, element::f32, element::bf16)) {
+             ov::disable_conversion(new_fc, element::f32, element::bf16);
+         }
+-        if (supports_config && !supports_config(new_fc, IC, OC, G))
++        if (supports_config && !supports_config(new_fc, IC, OC, group_size))
+             return false;
+ 
+         result_nodes.push_back(new_fc);
+diff --git a/src/common/transformations/src/transformations/op_conversions/convert_gather_matmul_to_compressed.cpp b/src/common/transformations/src/transformations/op_conversions/convert_gather_matmul_to_compressed.cpp
+--- a/src/common/transformations/src/transformations/op_conversions/convert_gather_matmul_to_compressed.cpp
++++ b/src/common/transformations/src/transformations/op_conversions/convert_gather_matmul_to_compressed.cpp
+@@ -72,11 +72,10 @@
+ 
+         const size_t IC = *(weights_shape.rbegin());
+         const size_t OC = *(weights_shape.rbegin() + 1);
+-        size_t G = 1;
+-        if (grouped) {
+-            G = has_transpose ? *(scale_shape.rbegin() + 2) : *(scale_shape.rbegin() + 1);
+-        }
+-        if (supports_config && !supports_config(new_bgm, IC, OC, G)) {
++        const size_t group_size = ov::pass::ConvertFullyConnectedToFullyConnectedCompressed::get_ic_group_size(
++            IC,
++            bgm_input_scale->get_output_shape(0));
++        if (supports_config && !supports_config(new_bgm, IC, OC, group_size)) {
+             return false;
+         }
+ 
+diff --git a/src/plugins/intel_cpu/src/nodes/fullyconnected.cpp b/src/plugins/intel_cpu/src/nodes/fullyconnected.cpp
+--- a/src/plugins/intel_cpu/src/nodes/fullyconnected.cpp
++++ b/src/plugins/intel_cpu/src/nodes/fullyconnected.cpp
+@@ -147,7 +147,7 @@
+ bool FullyConnected::isSupportedCompressedOperation([[maybe_unused]] const std::shared_ptr<ov::Node>& op,
+                                                     [[maybe_unused]] size_t IC,
+                                                     [[maybe_unused]] size_t OC,
+-                                                    [[maybe_unused]] size_t G,
++                                                    [[maybe_unused]] size_t group_size,
+                                                     [[maybe_unused]] const Config& config) noexcept {
+ #if defined(OPENVINO_ARCH_X86_64)
+     try {
+@@ -175,7 +175,7 @@
+             }
+             // Grouped scales over IC are rejected by oneDNN for fp8 weights
+             // (brgemm_matmul_utils.cpp, per-K weight scales check).
+-            if (G != 1) {
++            if (group_size != IC) {
+                 return false;
+             }
+             // The fp8 dequantization scheme is scale-only.
+@@ -218,7 +218,7 @@
+             }
+         }
+ 
+-        if (IC % G != 0 || IC / G < 4 || OC == 1) {
++        if (IC % group_size != 0 || group_size < 4 || OC == 1) {
+             return false;
+         }
+ 
+@@ -245,7 +245,7 @@
+ 
+         const auto scalesShape = op->input(WEIGHT_SCALES).get_shape();
+         const bool isChannelWise = shape_size(scalesShape) == OC;
+-        const bool hasValidGroupGeometry = IC % G == 0 && IC / G >= 4 && OC != 1 && (IC / G) % 32 == 0;
++        const bool hasValidGroupGeometry = IC % group_size == 0 && group_size >= 4 && OC != 1 && group_size % 32 == 0;
+         const bool isGroupWise = !isChannelWise && hasValidGroupGeometry;
+ 
+         if (!isChannelWise && !isGroupWise) {
+diff --git a/src/plugins/intel_cpu/src/nodes/fullyconnected.h b/src/plugins/intel_cpu/src/nodes/fullyconnected.h
+--- a/src/plugins/intel_cpu/src/nodes/fullyconnected.h
++++ b/src/plugins/intel_cpu/src/nodes/fullyconnected.h
+@@ -75,7 +75,7 @@
+     static bool isSupportedCompressedOperation(const std::shared_ptr<ov::Node>& op,
+                                                size_t IC,
+                                                size_t OC,
+-                                               size_t G,
++                                               size_t group_size,
+                                                const Config& config) noexcept;
+     static ov::element::TypeVector getSupportedCompressedWeightsTypes();
+     static ov::element::TypeVector getSupportedCompressedActivationsTypes();
+diff --git a/src/plugins/intel_cpu/src/nodes/gathermatmul.cpp b/src/plugins/intel_cpu/src/nodes/gathermatmul.cpp
+--- a/src/plugins/intel_cpu/src/nodes/gathermatmul.cpp
++++ b/src/plugins/intel_cpu/src/nodes/gathermatmul.cpp
+@@ -93,7 +93,7 @@
+ bool GatherMatmul::isSupportedCompressedOperation([[maybe_unused]] const std::shared_ptr<ov::Node>& op,
+                                                   [[maybe_unused]] size_t IC,
+                                                   [[maybe_unused]] size_t OC,
+-                                                  [[maybe_unused]] size_t G,
++                                                  [[maybe_unused]] size_t group_size,
+                                                   [[maybe_unused]] const Config& config) noexcept {
+ #ifdef OPENVINO_ARCH_X86_64
+     try {
+@@ -121,11 +121,11 @@
+             }
+         }
+ 
+-        if (IC % G != 0) {
++        if (IC % group_size != 0) {
+             return false;  // sanity check IC must be evenly divided by the group size
+         }
+ 
+-        if (IC / G < 4) {
++        if (group_size < 4) {
+             return false;  // minimal group size should be 4
+         }
+ 
+diff --git a/src/plugins/intel_cpu/src/nodes/gathermatmul.h b/src/plugins/intel_cpu/src/nodes/gathermatmul.h
+--- a/src/plugins/intel_cpu/src/nodes/gathermatmul.h
++++ b/src/plugins/intel_cpu/src/nodes/gathermatmul.h
+@@ -41,7 +41,7 @@
+     static bool isSupportedCompressedOperation(const std::shared_ptr<ov::Node>& op,
+                                                size_t IC,
+                                                size_t OC,
+-                                               size_t G,
++                                               size_t group_size,
+                                                const Config& config) noexcept;
+     static ov::element::TypeVector getSupportedCompressedWeightsTypes();
+     static ov::element::TypeVector getSupportedCompressedActivationsTypes();
+diff --git a/src/plugins/intel_cpu/src/transformations/cpu_opset/convert_to_cpu_specific_opset.hpp b/src/plugins/intel_cpu/src/transformations/cpu_opset/convert_to_cpu_specific_opset.hpp
+--- a/src/plugins/intel_cpu/src/transformations/cpu_opset/convert_to_cpu_specific_opset.hpp
++++ b/src/plugins/intel_cpu/src/transformations/cpu_opset/convert_to_cpu_specific_opset.hpp
+@@ -53,30 +53,36 @@
+     // TransformMoeBlockToGatherMatmuls
+     CPU_REGISTER_PASS_X64(manager, ov::pass::ConvertTiledMoeBlockToGatherMatmuls);
+     CPU_REGISTER_PASS_X64(manager, ov::pass::Validate);
+-    CPU_REGISTER_PASS_X64(
+-        manager,
+-        ov::pass::ConvertGatherMatmulToGatherMatmulCompressed,
+-        ov::intel_cpu::node::GatherMatmul::getSupportedCompressedActivationsTypes(),
+-        ov::intel_cpu::node::GatherMatmul::getSupportedCompressedWeightsTypes(),
+-        [&](const std::shared_ptr<ov::op::internal::GatherMatmulCompressed>& gather_matmul,
+-            size_t IC,
+-            size_t OC,
+-            size_t G) {
+-            return ov::intel_cpu::node::GatherMatmul::isSupportedCompressedOperation(gather_matmul, IC, OC, G, config);
+-        });
++    CPU_REGISTER_PASS_X64(manager,
++                          ov::pass::ConvertGatherMatmulToGatherMatmulCompressed,
++                          ov::intel_cpu::node::GatherMatmul::getSupportedCompressedActivationsTypes(),
++                          ov::intel_cpu::node::GatherMatmul::getSupportedCompressedWeightsTypes(),
++                          [&](const std::shared_ptr<ov::op::internal::GatherMatmulCompressed>& gather_matmul,
++                              size_t IC,
++                              size_t OC,
++                              size_t group_size) {
++                              return ov::intel_cpu::node::GatherMatmul::isSupportedCompressedOperation(gather_matmul,
++                                                                                                       IC,
++                                                                                                       OC,
++                                                                                                       group_size,
++                                                                                                       config);
++                          });
+     CPU_REGISTER_PASS_ARM64(manager, ov::pass::ConvertTiledMoeBlockToGatherMatmuls);
+     CPU_REGISTER_PASS_ARM64(manager, ov::pass::Validate);
+-    CPU_REGISTER_PASS_ARM64(
+-        manager,
+-        ov::pass::ConvertGatherMatmulToGatherMatmulCompressed,
+-        ov::intel_cpu::node::GatherMatmul::getSupportedCompressedActivationsTypes(),
+-        ov::intel_cpu::node::GatherMatmul::getSupportedCompressedWeightsTypes(),
+-        [&](const std::shared_ptr<ov::op::internal::GatherMatmulCompressed>& gather_matmul,
+-            size_t IC,
+-            size_t OC,
+-            size_t G) {
+-            return ov::intel_cpu::node::GatherMatmul::isSupportedCompressedOperation(gather_matmul, IC, OC, G, config);
+-        });
++    CPU_REGISTER_PASS_ARM64(manager,
++                            ov::pass::ConvertGatherMatmulToGatherMatmulCompressed,
++                            ov::intel_cpu::node::GatherMatmul::getSupportedCompressedActivationsTypes(),
++                            ov::intel_cpu::node::GatherMatmul::getSupportedCompressedWeightsTypes(),
++                            [&](const std::shared_ptr<ov::op::internal::GatherMatmulCompressed>& gather_matmul,
++                                size_t IC,
++                                size_t OC,
++                                size_t group_size) {
++                                return ov::intel_cpu::node::GatherMatmul::isSupportedCompressedOperation(gather_matmul,
++                                                                                                         IC,
++                                                                                                         OC,
++                                                                                                         group_size,
++                                                                                                         config);
++                            });
+ 
+     CPU_REGISTER_PASS_COMMON(manager, ConvertMatMulToFC);
+     CPU_REGISTER_PASS_COMMON(manager, FullyConnectedBiasFusion);
+@@ -86,8 +92,11 @@
+         pass::ConvertFullyConnectedToFullyConnectedCompressed,
+         ov::intel_cpu::node::FullyConnected::getSupportedCompressedActivationsTypes(),
+         ov::intel_cpu::node::FullyConnected::getSupportedCompressedWeightsTypes(),
+-        [&config](const std::shared_ptr<ov::op::internal::FullyConnected>& fc, size_t IC, size_t OC, size_t G) {
+-            return ov::intel_cpu::node::FullyConnected::isSupportedCompressedOperation(fc, IC, OC, G, config);
++        [&config](const std::shared_ptr<ov::op::internal::FullyConnected>& fc,
++                  size_t IC,
++                  size_t OC,
++                  size_t group_size) {
++            return ov::intel_cpu::node::FullyConnected::isSupportedCompressedOperation(fc, IC, OC, group_size, config);
+         });
+ 
+     CPU_REGISTER_PASS_X64(manager, pass::ConvertFCToFCQuantizedLegacy);
diff --git a/pkgs/by-name/op/openvino/gcc-16-fix.patch b/pkgs/by-name/op/openvino/gcc-16-fix.patch
deleted file mode 100644
index 26d3183ea093..000000000000
--- a/pkgs/by-name/op/openvino/gcc-16-fix.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-diff --git a/cmake/developer_package/compile_flags/functions.cmake b/cmake/developer_package/compile_flags/functions.cmake
-index baff79893fe0..a2ca8fa764c1 100644
---- a/cmake/developer_package/compile_flags/functions.cmake
-+++ b/cmake/developer_package/compile_flags/functions.cmake
-@@ -290,7 +290,11 @@ macro(ov_arm_sve_optimization_flags flags)
-                 # (svld1/svmla_f32/...) and are unaffected. Both GCC and Clang auto-vectorize to SVE here,
-                 # but the knob is compiler-specific (Android/MSVC/IntelLLVM handled above).
-                 if(CMAKE_CXX_COMPILER_ID STREQUAL "GNU")
--                    list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    if(CMAKE_CXX_COMPILER_VERSION VERSION_GREATER_EQUAL 16)
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=asimd-only)
-+                    else()
-+                        list(APPEND ${flags} --param=aarch64-autovec-preference=1)
-+                    endif()
-                 elseif(CMAKE_CXX_COMPILER_ID MATCHES "^(Clang|AppleClang)$")
-                     list(APPEND ${flags} -mllvm -scalable-vectorization=off)
-                 endif()
diff --git a/pkgs/by-name/op/openvino/package.nix b/pkgs/by-name/op/openvino/package.nix
index ac8ec9a4b6c5..531349962a19 100644
--- a/pkgs/by-name/op/openvino/package.nix
+++ b/pkgs/by-name/op/openvino/package.nix
@@ -55,14 +55,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "openvino";
-  version = "2026.4.0";
+  version = "2026.5.1";
 
   src = fetchFromGitHub {
     owner = "openvinotoolkit";
     repo = "openvino";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-WIFbm2/lptoJGBVqpYM/qD9MHOTpayMT95fXOLmlfP4=";
+    hash = "sha256-NF36trlLQcF5+o/snzmdqduzPyN5L7BH94d9+GAyzPg=";
   };
 
   outputs = [
@@ -91,10 +91,9 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     # https://aur.archlinux.org/cgit/aur.git/tree/010-openvino-change-install-paths.patch?h=openvino
     ./cmake-install-paths.patch
-
-    # Fix aarch64 build on GCC 16
-    # Upstream PR: https://github.com/openvinotoolkit/openvino/pull/38268/changes
-    ./gcc-16-fix.patch
+    # Backport of https://github.com/openvinotoolkit/openvino/pull/39798 without its tests;
+    # the CPU plugin miscomputes MatMulNBits with per-channel scales, failing onnxruntime's tests.
+    ./cpu-fix-per-ic-decompression-scales.patch
   ];
 
   cmakeFlags = [
