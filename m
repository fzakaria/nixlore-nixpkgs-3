From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python3Packages.numba: add a CUDA kernel execution test
Date: Wed, 16 Dec 2026 17:46:42 +0000
Message-ID: <603304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603304
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related to #365262

Assisted-by: OpenAI Codex (GPT-6.3-astra) · Nix · Python · Google Colab CLI

**Tesla T4 · sm_75 · 580.82.07 · Google Colab**

| Tester | CUDA toolkit | Exit | Result |
| --- | --- | ---: | --- |
| `cuda-detect` | 13.5 | 0 | Pass |
| `cuda.kernel` | 12.9 | 0 | Pass |
| `cuda.kernel` | 13.0 | 0 | Pass |
| `cuda.kernel` | 13.5 | 1 | `CUDA_ERROR_UNSUPPORTED_PTX_VERSION` (9.5 > 9.0) |

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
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

`python3Packages.numba.testers.cuda.kernel` · Tesla T4 · Colab · 580.82.07
```text
Host driver /usr/lib64-nvidia/libcuda.so.580.82.07
==== detect /nix/store/3nz4i6nn79ivfibn3p6ya3xxjv9053df-numba-cuda-detect/bin/numba-cuda-detect
Found 1 CUDA devices
id 0             b'Tesla T4'                              [SUPPORTED]
                      Compute Capability: 7.5
Summary:
	1/1 devices are supported
EXIT detect 0
==== cuda135 /nix/store/cbkli3nnpzbh74blnlchd6ja5c78xcgp-tester-numba-cuda-kernel/bin/tester-numba-cuda-kernel
b'Tesla T4', compute capability (7, 5), CUDA driver API (13, 0), toolkit 13.5
numba.cuda.cudadrv.driver.LinkerError: [222] Call to cuLinkAddData results in CUDA_ERROR_UNSUPPORTED_PTX_VERSION
ptxas application ptx input, line 9; fatal   : Unsupported .version 9.5; current version is '9.0'
EXIT cuda135 1
==== cuda130 /nix/store/sz1r8fl1ynq9p9pqgp9751z21zhcibwr-tester-numba-cuda-kernel/bin/tester-numba-cuda-kernel
b'Tesla T4', compute capability (7, 5), CUDA driver API (13, 0), toolkit 13.0
EXIT cuda130 0
==== cuda129 /nix/store/91z2a4av39k0m90yw674sp1wsv9nbwb4-tester-numba-cuda-kernel/bin/tester-numba-cuda-kernel
b'Tesla T4', compute capability (7, 5), CUDA driver API (13, 0), toolkit 12.9
EXIT cuda129 0
```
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603304
base-commit: a263d0bc0d53e171ab48db6e0411c59436749888
