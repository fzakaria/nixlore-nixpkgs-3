From: "EvilBoi123" <EvilBoi123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: onnxruntime
Date: Fri, 18 Dec 2026 11:26:47 +0000
Message-ID: <604169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/604169
X-GitHub-Login: EvilBoi123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

nix build nixpkgs#onnxruntime

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357842514

### Relevant log output
```console
[ 70%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/tensor/dynamic_time_warping.cc.o[0m
[ 70%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/tensor/shrunken_gather.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/tensor/unfold.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/tokenizer.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/beam_search.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/beam_search_parameters.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/beam_search_scorer.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/generation_device_helper.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/greedy_search.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/greedy_search_parameters.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/logits_processor.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/sampling.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/sampling_parameters.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/sequences.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_base.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_gpt.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_t5_decoder.cc.o[0m
[ 71%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_t5_encoder.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_whisper_decoder.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/transformers/subgraph_whisper_encoder.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/unique.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/utils/dump_tensor.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/contrib_ops/cpu/word_conv_embedding.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_providers.dir/build/source/onnxruntime/core/dlpack/dlpack_converter.cc.o[0m
[ 72%] [1m[32mLinking CXX static library libonnxruntime_providers.a[0m
[ 72%] Built target onnxruntime_providers
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/base_tester.cc.o[0m
[ 72%] [32mBuilding C object CMakeFiles/onnxruntime.dir/generated_source.c.o[0m
[ 72%] [1m[32mLinking CXX shared library libonnxruntime.so[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/checkers.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/dummy_allocator.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/framework_test_utils.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/function_test_util.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/graph_transform_test_builder.cc.o[0m
[01m[K/build/source/onnxruntime/test/unittest_util/graph_transform_test_builder.cc:[m[K In function '[01m[Kvoid onnxruntime::test::[01;32m[KTransformerTester[m[K(const std::function<void(ModelTestBuilder&)>&, const std::function<void(InferenceSessionWrapper&)>&, onnxruntime::TransformerLevel, onnxruntime::TransformerLevel, int, double, double, std::unique_ptr<onnxruntime::GraphTransformer>, const std::function<void(onnxruntime::SessionOptions&)>&, const onnxruntime::InlinedHashSet<std::__cxx11::basic_string<char> >&, std::unique_ptr<onnxruntime::IExecutionProvider>)[m[K':
[01m[K/build/source/onnxruntime/test/unittest_util/graph_transform_test_builder.cc:161:36:[m[K [01;35m[Kwarning: [m[Kignoring return value of '[01m[Kbool google::protobuf::MessageLite::[01;32m[KSerializeToString[m[K(std::string*) const[m[K', declared with attribute '[01m[Knodiscard[m[K' [[01;35m[K]8;;https://gcc.gnu.org/onlinedocs/gcc-16.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result]8;;[m[K]
  161 |   [01;35m[Kmodel.ToProto().SerializeToString(&model_data)[m[K;
      |   [01;35m[K~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~[m[K
In file included from [01m[K/nix/store/qv86076ylkkpy6f8d0flchdvdv607lbv-protobuf-36.2-dev/include/google/protobuf/generated_message_tctable_decl.h:23[m[K,
                 from [01m[K/build/source/build/_deps/onnx-build/onnx/onnx-ml.pb.h:24[m[K,
                 from [01m[K/nix/store/54yzskzwmapls2awvih149wyzci717gw-onnx-src/onnx/onnx_pb.h:51[m[K,
                 from [01m[K/nix/store/54yzskzwmapls2awvih149wyzci717gw-onnx-src/onnx/defs/data_type_utils.h:13[m[K,
                 from [01m[K/nix/store/54yzskzwmapls2awvih149wyzci717gw-onnx-src/onnx/defs/schema.h:24[m[K,
                 from [01m[K/build/source/include/onnxruntime/core/graph/onnx_protobuf.h:22[m[K,
                 from [01m[K/build/source/include/onnxruntime/core/framework/data_types.h:21[m[K,
                 from [01m[K/build/source/include/onnxruntime/core/framework/ort_value.h:11[m[K,
                 from [01m[K/build/source/include/onnxruntime/core/graph/graph.h:30[m[K,
                 from [01m[K/build/source/onnxruntime/test/unittest_util/graph_transform_test_builder.h:11[m[K,
                 from [01m[K/build/source/onnxruntime/test/unittest_util/graph_transform_test_builder.cc:4[m[K:
[01m[K/nix/store/qv86076ylkkpy6f8d0flchdvdv607lbv-protobuf-36.2-dev/include/google/protobuf/message_lite.h:608:44:[m[K [01;36m[Knote: [m[Kdeclared here
  608 |   PROTOBUF_FUTURE_ADD_EARLY_NODISCARD bool [01;36m[KSerializeToString[m[K(
      |                                            [01;36m[K^~~~~~~~~~~~~~~~~[m[K
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/op_tester.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/qdq_test_utils.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/test_allocator_manager.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_unittest_utils.dir/build/source/onnxruntime/test/unittest_util/test_dynamic_plugin_ep.cc.o[0m
[ 72%] [1m[32mLinking CXX static library libonnxruntime_unittest_utils.a[0m
[ 72%] Built target onnxruntime_unittest_utils
[ 72%] [32mBuilding CXX object CMakeFiles/onnx_test_runner.dir/build/source/onnxruntime/test/onnx/main.cc.o[0m
[ 72%] [1m[32mLinking CXX executable onnx_test_runner[0m
[ 72%] Built target onnxruntime
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/cuda_op_test_utils.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/denormal_test.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/dnnl_op_test_utils.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/logging/logging_test.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/logging/sinks_test.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/narrow_test.cc.o[0m
[ 72%] [32mBuilding CXX object CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/random_generator_test.cc.o[0m
In file included from [01m[K/build/source/include/onnxruntime/core/framework/data_types.h:21[m[K,
                 from [01m[K/build/source/include/onnxruntime/core/framework/tensor.h:18[m[K,
                 from [01m[K/build/source/onnxruntime/test/common/tensor_op_test_utils.h:16[m[K,
                 from [01m[K/build/source/onnxruntime/test/common/random_generator_test.cc:5[m[K:
[01m[K/build/source/include/onnxruntime/core/graph/onnx_protobuf.h:22:10:[m[K [01;31m[Kfatal error: [m[Konnx/defs/schema.h: No such file or directory
   22 | #include [01;31m[K"onnx/defs/schema.h"[m[K
      |          [01;31m[K^~~~~~~~~~~~~~~~~~~~[m[K
compilation terminated.
make[2]: *** [CMakeFiles/onnxruntime_test_all.dir/build.make:166: CMakeFiles/onnxruntime_test_all.dir/build/source/onnxruntime/test/common/random_generator_test.cc.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:2270: CMakeFiles/onnxruntime_test_all.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 72%] Built target onnx_test_runner
make: *** [Makefile:149: all] Error 2
```
### Additional context

_No response_

### System metadata

cancel@nixos ~ [1]> nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.9, NixOS, 27.05 (Axolotl), 27.05.20261216.a263d0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - nixpkgs: `/nix/store/73y8k1fwzb09r3vbp73hhhybdfa11kpx-source`

### Notify maintainers

@puffnfresh @ck3d

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/604169
