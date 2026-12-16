From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] openmpi: fix CUDA detection by linking against the driver stub
Date: Wed, 16 Dec 2026 17:30:37 +0000
Message-ID: <603291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603291
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216173037.UOX6IyBtUquMx4vRDnyXqo51ge-IyxHh1xFXQA1sv0s@z>

Fixes #423154

Assisted-by: OpenAI Codex (GPT-6.3-astra) · Nix · Python · Google Colab CLI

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

Open MPI 5.0.11 · mpi4py 4.1.2 · Allreduce · 2 ranks · 1 Tesla T4
```text
openmpi> checking for cuda library (cuda) in /nix/store/r7cs7pz8rm2gwkxrys067h9nsgg0wy84-cuda13.5-cuda_cudart-13.5.37/lib/stubs... found
openmpi> checking for cuMemFree... yes
openmpi> CUDA support: yes
openmpi> #define MPIX_CUDA_AWARE_SUPPORT 1

GPU, driver, compute capability: Tesla T4, 580.82.07, 7.5
mca:mpi:base:param:mpi_built_with_cuda_support:value:false
EXIT before cpu 0
before rank 0 MPIX_Query_cuda_support=0
cupy rank 0 entering Allreduce
[T4-host:04924] Signal: Segmentation fault (11)
EXIT before cupy 139
mca:mpi:base:param:mpi_built_with_cuda_support:value:true
EXIT fixed cpu 0
[T4-host:04992] pml_ucx.c:335  Warning: UCP worker does not support MPI_THREAD_MULTIPLE. PML UCX could not be selected
fixed rank 0 MPIX_Query_cuda_support=1
fixed rank 1 MPIX_Query_cuda_support=1
cupy rank 0 entering Allreduce
EXIT fixed cupy 0
numba rank 1 passed [0, 2, 4, 6, 8, 10, 12, 14, 16, 18]
numba rank 0 passed [0, 2, 4, 6, 8, 10, 12, 14, 16, 18]
EXIT fixed numba 0
CuPy imported before MPI 14.2.0
EXIT fixed issue 0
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
GitHub: https://github.com/NixOS/nixpkgs/pull/603291
base-commit: ac038b8b91b4ad934444aa2d38c990863fd91bde
