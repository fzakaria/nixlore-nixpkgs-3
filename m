From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] intel-graphics-compiler: 2.42.6 -> 2.43.9, intel-compute-runtime: 26.40.40196.8 -> 26.44.40734.8
Date: Sat, 19 Dec 2026 12:39:10 +0000
Message-ID: <604630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604630
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219123910.eH7_bHcrohKpd3EIdMIFVtPV0Vgmi-FH4tbjqpa87SY@z>

https://github.com/intel/intel-graphics-compiler/releases/tag/v2.43.9
https://github.com/intel/compute-runtime/releases/tag/26.44.40734.8

The compute-runtime release notes list intel-graphics-compiler 2.43.9. vc-intrinsics and SPIRV-LLVM-Translator follow the IGC release notes. The translator is pinned to the commit they list: the next tag, v22.1.8, needs spirv-headers >= 1.4.370.0, which is only in staging.

Tested on Arrow Lake iGPU with OpenVINO 2026.5.1 (#604585): Qwen3-ASR-1.7B runs on GPU, which fails to compile its OpenCL kernels with IGC 2.42.6.

AI assistance: prepared with an AI coding agent (DeepSeek Harness).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/604630
base-commit: 37afdd995246d60dc8f762576a03f69f6d964048
