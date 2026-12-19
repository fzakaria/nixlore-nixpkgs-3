From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rocmPackages_7.migraphx: namespace TensorFlow protobuf descriptors
Date: Sat, 19 Dec 2026 23:13:57 +0000
Message-ID: <604847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604847
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Description

`rocmPackages.migraphx` compiles its bundled TensorFlow `.proto` files (`tensor_shape.proto`, `attr_value.proto`, `function.proto`, `graph.proto`, `node_def.proto`, `op_def.proto`, `resource_handle.proto`, `tensor.proto`, `types.proto`, `versions.proto`) with unqualified filenames and `package tensorflow;` against the shared `libprotobuf.so`.

Because `libmigraphx_c.so.3` unconditionally links `libmigraphx_tf.so`, loading MIGraphX (for example via the ONNX Runtime MIGraphX Execution Provider in `immich-ml` or `darktable` with G'MIC/OpenCV) into any process that already loaded `libopencv_dnn.so` or `libtensorflow_framework.so` aborts during `dlopen()`:
```text
E descriptor_database.cc:683] File already exists in database: tensor_shape.proto
F descriptor.cc:2356] Check failed: GeneratedDatabase()->Add(encoded_file_descriptor, size)
```
Upstream issue: https://github.com/ROCm/AMDMIGraphX/issues/5089

### Changes

- Prefix `src/tf/*.proto` with `migraphx_tf_` and update `src/tf/CMakeLists.txt`, internal `.proto` imports, and `#include <graph.pb.h>` references (`src/tf/include/migraphx/tf/tf_parser.hpp`, `src/tf/tf_parser.cpp`) so protobuf descriptor filenames no longer collide with `libopencv_dnn.so`.
- Rename `package tensorflow;` to `package tensorflow_for_migraphx;` (matching MIGraphX's existing `package onnx_for_migraphx;` convention in `src/onnx/`) and alias `namespace tensorflow = tensorflow_for_migraphx;` inside `migraphx::tf::tf_parser.hpp`, avoiding symbol/package collisions with `libtensorflow_framework.so` as well.
- Add `passthru.tests.opencv-dnn-coexistence` to verify `libopencv_dnn.so` (`RTLD_GLOBAL`) and `libmigraphx_c.so.3` can be `dlopen`ed in the same process.

*AI disclosure: An AI coding assistant helped diagnose the protobuf descriptor collision, draft this patch, and prepare the PR; all changes were reviewed and verified with `nixpkgs-vet` and Nix evaluation.*

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604847
base-commit: 529f882dcb1f5590041b6ff5c123d22377d4144d
