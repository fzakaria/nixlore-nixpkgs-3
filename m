From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llama-cpp: fix vulkan build with prefetch shaderc deps
Date: Mon, 21 Dec 2026 03:56:21 +0000
Message-ID: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221035621.BB6Ws6RqAcW9N9tP1IusFhkG-xtmRCxSiyVL26ZHwpU@z>

Follow-up #604538

The upstream now uses the dependencies pinned in `sources.json` instead of using the system's shaderc during Vulkan builds. This broke `llama-cpp-vulkan` because the Nix sandbox has no network access. This was fixed by bundling them in `$out/third_party/` and passing the result via `GGML_VULKAN_SHADERC_SOURCE_DIR`.

Additionally, update.sh now reads and updates shaderc and its dependencies from `ggml/src/ggml-vulkan/cmake/shaderc/sources.json`.

### Verification
On x86_64-linux, I built `llama-cpp-vulkan` and confirmed that `llama-bench` works.

llama-bench output
```
○ /nix/store/3cy9gx0z6hgnflymrqmvm9d4pbfsb8hv-llama-cpp-1.2.0/bin/llama-bench -hf unsloth/Qwe
n3.5-0.8B-GGUF:Q8_0
ggml_vulkan: Found 3 Vulkan devices:
ggml_vulkan: 0 = AMD Ryzen 9 9950X3D 16-Core Processor (RADV RAPHAEL_MENDOCINO) (radv) | uma: 1 | rebar: 1 | fp16: dot2 | bf16: 0 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 65536 | int dot: 1 | matrix cores: none
ggml_vulkan: 1 = Intel(R) Graphics (BMG G31) (Intel open-source Mesa driver) | uma: 0 | rebar: 1 | fp16: 1 | bf16: 1 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 49152 | int dot: 1 | matrix cores: KHR_coopmat
ggml_vulkan: 2 = Intel(R) Graphics (BMG G31) (Intel open-source Mesa driver) | uma: 0 | rebar: 1 | fp16: 1 | bf16: 1 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 49152 | int dot: 1 | matrix cores: KHR_coopmat
load_backend: loaded Vulkan backend from /nix/store/3cy9gx0z6hgnflymrqmvm9d4pbfsb8hv-llama-cpp-1.2.0/bin/libggml-vulkan.so
load_backend: loaded CPU backend from /nix/store/3cy9gx0z6hgnflymrqmvm9d4pbfsb8hv-llama-cpp-1.2.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B Q8_0               | 763.78 MiB |   752.39 M | Vulkan     |  -1 |           pp512 |    12181.08 ± 485.96 |
| qwen35 0.8B Q8_0               | 763.78 MiB |   752.39 M | Vulkan     |  -1 |           tg128 |       269.28 ± 14.79 |

build: 7b923e6 (13368)
```
I also tested the update script via `update.nix` by replacing all dependency pins with dummy values in a worktree and confirming the script restored the correct revs and hashes from upstream's `sources.json`.

### AI disclosure
Mistral Vibe with Mistral 5 Flash high (Mistral) investigated the upstream CMake changes, drafted the package.nix and update.sh changes, and tested the update script. I chose the GGML_VULKAN_SHADERC_SOURCE_DIR approach, asked for update.sh to sync the dependency pins, wrote the commit message, and reviewed the full diff.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605331
base-commit: ed1c5e3084824e82870fd4825480ea96de9a6801
