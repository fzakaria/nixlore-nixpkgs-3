From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-modelopt: fix build
Date: Sat, 02 Jan 2027 06:57:45 +0000
Message-ID: <610458.patch.92fda7546c36@nixpkgs.nixlore.dev>
In-Reply-To: <610458@nixpkgs.nixlore.dev>
References: <610458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610458/commits/92fda7546c36f3f1def0aa6efdcd0d1825902e4b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-modelopt/default.nix               |  13 ++
 .../nvidia-modelopt/onnx-ir-version.patch     | 112 ++++++++++++++++++
 2 files changed, 125 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-modelopt/onnx-ir-version.patch

diff --git a/pkgs/development/python-modules/nvidia-modelopt/default.nix b/pkgs/development/python-modules/nvidia-modelopt/default.nix
index e4e26e638a29..1ad9b678063d 100644
--- a/pkgs/development/python-modules/nvidia-modelopt/default.nix
+++ b/pkgs/development/python-modules/nvidia-modelopt/default.nix
@@ -78,6 +78,12 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-bZpGfe3XxddR7VRWVG2Nl+HAXawI4zInOhzrSF+gDhE=";
   };
 
+  patches = [
+    # ONNX 1.24 rejects FP4 tensors with IR 10; backport the pending upstream fix:
+    # https://github.com/NVIDIA/Model-Optimizer/pull/3619
+    ./onnx-ir-version.patch
+  ];
+
   # Don't apply upstream's per-test wall-clock timeouts: the ONNX tests that run a large Conv (test_conv_isinf_*)
   # exceed them on busy builders.
   postPatch = ''
@@ -206,6 +212,13 @@ buildPythonPackage (finalAttrs: {
     "tests/unit/torch/test_import.py"
   ];
 
+  disabledTests = [
+    # This test bypasses Model Opt's serializer and hits PyTorch 2.15's hard-coded IR 10,
+    # which ONNX 1.24 rejects for FLOAT4E2M1 (IR 11 required).
+    # https://github.com/NVIDIA/Model-Optimizer/issues/3616
+    "test_private_table_preserves_nvfp4_carrier_dtype"
+  ];
+
   disabledTestPaths = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # ONNX Runtime 1.32 rejects FP16 scales in QLinear* nodes on aarch64.
     "tests/unit/onnx/quantization/test_dla_qdq_rules.py::test_dla_quantizes_adjacent_layers"
diff --git a/pkgs/development/python-modules/nvidia-modelopt/onnx-ir-version.patch b/pkgs/development/python-modules/nvidia-modelopt/onnx-ir-version.patch
new file mode 100644
index 000000000000..111bab107046
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-modelopt/onnx-ir-version.patch
@@ -0,0 +1,112 @@
+diff --git a/modelopt/onnx/export/nvfp4_exporter.py b/modelopt/onnx/export/nvfp4_exporter.py
+index 18fb6be4f..c85657d9b 100644
+--- a/modelopt/onnx/export/nvfp4_exporter.py
++++ b/modelopt/onnx/export/nvfp4_exporter.py
+@@ -436,5 +436,6 @@ class NVFP4QuantExporter(ONNXQuantExporter):
+                 opset for opset in onnx_model.opset_import if opset.domain in {"", "ai.onnx"}
+             )
+             default_opset.version = max(default_opset.version, 23)
++            onnx_model.ir_version = utils.get_compatible_ir_version(onnx_model)
+ 
+         return onnx_model
+diff --git a/modelopt/onnx/utils.py b/modelopt/onnx/utils.py
+index 7c78e7678..b3cd1ed21 100644
+--- a/modelopt/onnx/utils.py
++++ b/modelopt/onnx/utils.py
+@@ -29,6 +29,7 @@ from typing import Any
+ import numpy as np
+ import onnx
+ import onnx_graphsurgeon as gs
++from google.protobuf.message import Message
+ from onnx.helper import get_attribute_value
+ from onnx_graphsurgeon import Constant, Node, Variable
+ from onnx_graphsurgeon.exporters.onnx_exporter import OnnxExporter
+@@ -869,6 +870,54 @@ def get_variable_inputs(node: Node) -> list[Variable]:
+     return var_inputs
+ 
+ 
++_DTYPE_IR_VERSIONS = {
++    dtype: version
++    for name, version in (
++        ("BFLOAT16", 4),
++        ("FLOAT8E4M3FN", 9),
++        ("FLOAT8E4M3FNUZ", 9),
++        ("FLOAT8E5M2", 9),
++        ("FLOAT8E5M2FNUZ", 9),
++        ("UINT4", 10),
++        ("INT4", 10),
++        ("FLOAT4E2M1", 11),
++        ("FLOAT8E8M0", 12),
++        ("UINT2", 13),
++        ("INT2", 13),
++        ("FLOAT6E2M3", 14),
++        ("FLOAT6E3M2", 14),
++    )
++    if (dtype := getattr(onnx.TensorProto, name, None)) is not None
++}
++
++
++def _tensor_element_types(message: Message) -> Iterator[int]:
++    if isinstance(message, onnx.TensorProto):
++        yield message.data_type
++    elif isinstance(message, (onnx.TypeProto.Tensor, onnx.TypeProto.SparseTensor)):
++        yield message.elem_type
++    else:
++        if isinstance(message, onnx.TypeProto.Map):
++            yield message.key_type
++        # Only visit message fields: reading raw_data or scalar attributes can copy weights.
++        for field in message.DESCRIPTOR.fields:
++            if field.message_type is None:
++                continue
++            if field.has_presence:
++                if message.HasField(field.name):
++                    yield from _tensor_element_types(getattr(message, field.name))
++            else:
++                for child in getattr(message, field.name):
++                    yield from _tensor_element_types(child)
++
++
++def get_compatible_ir_version(model: onnx.ModelProto, *, baseline: int = 10) -> int:
++    """Return the baseline IR or the minimum required by explicit tensor types, whichever is higher."""
++    for dtype in _tensor_element_types(model):
++        baseline = max(baseline, _DTYPE_IR_VERSIONS.get(dtype, 0))
++    return baseline
++
++
+ def save_onnx(model: onnx.ModelProto, onnx_path: str, save_as_external_data: bool = False):
+     """Save an ONNX model to given path. If a model is larger than 2GB, will save with external data."""
+     size_threshold = 2 * (1024**3)  # 2GB
+@@ -885,8 +934,7 @@ def save_onnx(model: onnx.ModelProto, onnx_path: str, save_as_external_data: boo
+                 f"Model size: {model_size} bytes, using external data: {save_as_external_data}"
+             )
+ 
+-    # Set ir_version to 10, remove it once ORT supports ir_version 11
+-    model.ir_version = 10
++    model.ir_version = get_compatible_ir_version(model)
+     if save_as_external_data:
+         external_data_name = os.path.basename(onnx_path) + "_data"
+         external_data_path = os.path.join(os.path.dirname(onnx_path), external_data_name)
+diff --git a/modelopt/torch/_deploy/utils/torch_onnx.py b/modelopt/torch/_deploy/utils/torch_onnx.py
+index 0e0c81519..822092be3 100644
+--- a/modelopt/torch/_deploy/utils/torch_onnx.py
++++ b/modelopt/torch/_deploy/utils/torch_onnx.py
+@@ -59,6 +59,7 @@ from modelopt.onnx.utils import (
+     fold_dq_fp32_to_fp16_casts,
+     fold_q_fp16_to_fp32_casts,
+     fold_qdq_scale_fp16_to_fp32_casts,
++    get_compatible_ir_version,
+     get_input_names,
+     get_input_shapes,
+     get_node_names,
+@@ -881,9 +882,8 @@ def get_onnx_bytes_and_metadata(
+         assert onnx_opset is not None
+         onnx_opt_graph = finalize_dynamo_export(onnx_opt_graph, onnx_opset)
+ 
+-    # TODO: Remove manual ir_version change once ORT supports ir_version 11
+-    # Must be set after all gs.export_onnx() calls as graphsurgeon resets ir_version
+-    onnx_opt_graph.ir_version = 10
++    # GraphSurgeon can reset the IR version at each export.
++    onnx_opt_graph.ir_version = get_compatible_ir_version(onnx_opt_graph)
+ 
+     # If the onnx model contains external data store the external tensors in one file and save the onnx model
+     if has_external_data(onnx_save_path):
