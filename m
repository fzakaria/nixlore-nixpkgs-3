From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llama-cpp: add shaderc sources for vulkan build
Date: Mon, 21 Dec 2026 03:56:21 +0000
Message-ID: <605331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605331
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221035621.fE_mOlpRZZX2m-scpwPixK9RWft0_tAqUvG5HpqZ2e8@z>

Fixes #607336
Follow-up #604538

The upstream now uses the dependencies pinned in `sources.json` instead of using the system's shaderc during Vulkan builds. This broke `llama-cpp-vulkan` because the Nix sandbox has no network access. This was fixed by bundling the nixpkgs sources of shaderc and its dependencies and passing the result via `GGML_VULKAN_SHADERC_SOURCE_DIR`.

### Verification
On x86_64-linux, I built `llama-cpp-vulkan` and `pkgsCross.aarch64-multiplatform.llama-cpp-vulkan`, and confirmed that `llama-bench` works.

llama-bench output
```
○ /nix/store/kj55riqj9s0iqm3zcis8jqdcjq51c4ix-llama-cpp-1.2.0/bin/llama-bench -hf unsloth/Qwen3.5-0.8B-GGUF:Q8_0
ggml_vulkan: Found 3 Vulkan devices:
ggml_vulkan: 0 = AMD Ryzen 9 9950X3D 16-Core Processor (RADV RAPHAEL_MENDOCINO) (radv) | uma: 1 | rebar: 1 | fp16: dot2 | bf16: 0 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 65536 | int dot: 1 | matrix cores: none
ggml_vulkan: 1 = Intel(R) Graphics (BMG G31) (Intel open-source Mesa driver) | uma: 0 | rebar: 1 | fp16: 1 | bf16: 1 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 49152 | int dot: 1 | matrix cores: KHR_coopmat
ggml_vulkan: 2 = Intel(R) Graphics (BMG G31) (Intel open-source Mesa driver) | uma: 0 | rebar: 1 | fp16: 1 | bf16: 1 | fp8: 0 | fp4: 0 | warp size: 32 | shared memory: 49152 | int dot: 1 | matrix cores: KHR_coopmat
load_backend: loaded Vulkan backend from /nix/store/kj55riqj9s0iqm3zcis8jqdcjq51c4ix-llama-cpp-1.2.0/bin/libggml-vulkan.so
load_backend: loaded CPU backend from /nix/store/kj55riqj9s0iqm3zcis8jqdcjq51c4ix-llama-cpp-1.2.0/bin/libggml-cpu-zen4.so
| model                          |       size |     params | backend    | ngl |            test |                  t/s |
| ------------------------------ | ---------: | ---------: | ---------- | --: | --------------: | -------------------: |
| qwen35 0.8B Q8_0               | 763.78 MiB |   752.39 M | Vulkan     |  -1 |           pp512 |    12028.97 ± 853.54 |
| qwen35 0.8B Q8_0               | 763.78 MiB |   752.39 M | Vulkan     |  -1 |           tg128 |       269.34 ± 11.96 |

build: 7b923e6 (13368)
```
### AI disclosure
Mistral Vibe with Mistral 5 Flash high (Mistral) investigated the upstream CMake changes and drafted the first version of the package.nix changes. Claude Code with Opus 5.5 medium and Opus 5.6 medium (Anthropic) switched it to the nixpkgs sources, drafted the commit message, and helped with the builds and tests. I chose the GGML_VULKAN_SHADERC_SOURCE_DIR approach and reviewed the full diff.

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
base-commit: a0be47a3a2cc692f58a653e18ff5562a7304fede
