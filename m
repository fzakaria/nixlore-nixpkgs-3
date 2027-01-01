From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.timm: 1.0.32 -> 1.1.0
Date: Fri, 01 Jan 2027 23:33:56 +0000
Message-ID: <610268.c8293675627@nixpkgs.nixlore.dev>
In-Reply-To: <610268@nixpkgs.nixlore.dev>
References: <610268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610268#issuecomment-8293675627
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 610268`
Commit: `51065dd8add12da7528f4458581c7f6b4080788a`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- python314Packages.nvidia-modelopt

  ✅ 8 packages built:

- python314Packages.torchbenchmark
- python314Packages.timm
- python314Packages.effdet
- python314Packages.open-clip-torch
- python314Packages.unstructured-inference
- docling-serve (python314Packages.docling-serve)
- python314Packages.docling-jobkit
- unstructured-api

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- python314Packages.nvidia-modelopt

  ✅ 6 packages built:

- python314Packages.effdet
- python314Packages.torchbenchmark
- python314Packages.timm
- docling-serve (python314Packages.docling-serve)
- python314Packages.open-clip-torch
- python314Packages.docling-jobkit

---

python314Packages.nvidia-modelopt
<pre>tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-static_per_tensor]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-static_per_tensor]
  /build/source/tests/_test_utils/torch/quantization/tensor_quantizer_common.py:443: UserWarning: 1/1 amax entries of this TensorQuantizer are zero or NaN at export time, which means calibration never activated the corresponding layer or expert (or saw NaN activations). Substituting maxbound so the exported scaling factor stays positive. Consider increasing the calibration size if the layer is expected to be active.
    amax = quantizer.export_amax()

tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestBlockQuantCPU::test_complex_padding
  /build/source/modelopt/torch/quantization/nn/modules/tensor_quantizer.py:1090: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:375.)
    outputs = outputs[self._slices]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_private_table_preserves_nvfp4_carrier_dtype - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_biased_nvfp4_precision_contract[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[64] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[65] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_fp8_nvfp4_autoquant[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_onnx_export_cpu.py::test_nvfp4_exported_onnx_is_topologically_sorted - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
= 6 failed, 2733 passed, 36 skipped, 12 xfailed, 586 warnings in 164.02s (0:02:44) =</pre>

---

python314Packages.nvidia-modelopt
<pre>tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[0.0-static_per_tensor]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-dynamic_nvfp4]
tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestTensorQuantizerCPU::test_amax_export_unusable_amax[nan-static_per_tensor]
  /build/source/tests/_test_utils/torch/quantization/tensor_quantizer_common.py:443: UserWarning: 1/1 amax entries of this TensorQuantizer are zero or NaN at export time, which means calibration never activated the corresponding layer or expert (or saw NaN activations). Substituting maxbound so the exported scaling factor stays positive. Consider increasing the calibration size if the layer is expected to be active.
    amax = quantizer.export_amax()

tests/unit/torch/quantization/test_tensor_quantizer_cpu.py::TestBlockQuantCPU::test_complex_padding
  /build/source/modelopt/torch/quantization/nn/modules/tensor_quantizer.py:1090: UserWarning: Using a non-tuple sequence for multidimensional indexing is deprecated and will be changed in pytorch 2.9; use x[tuple(seq)] instead of x[seq]. In pytorch 2.9 this will be interpreted as tensor index, x[torch.tensor(seq)], which will result either in an error or a different result (Triggered internally at /build/pytorch/torch/csrc/autograd/python_variable_indexing.cpp:375.)
    outputs = outputs[self._slices]

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_private_table_preserves_nvfp4_carrier_dtype - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_biased_nvfp4_precision_contract[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[64] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_keeps_small_nvfp4_scales[65] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_dynamo_onnx_export.py::test_helper_exports_fp8_nvfp4_autoquant[fp32] - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
FAILED tests/unit/torch/quantization/test_onnx_export_cpu.py::test_nvfp4_exported_onnx_is_topologically_sorted - onnx.onnx_cpp2py_export.checker.ValidationError: Data type float4e2m1 used ...
= 6 failed, 2237 passed, 28 skipped, 89 deselected, 12 xfailed, 581 warnings in 328.79s (0:05:28) =</pre>
