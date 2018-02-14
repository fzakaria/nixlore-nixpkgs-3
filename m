From: "yuriaisaka" <yuriaisaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] caffe2: init at 0.8.1
Date: Wed, 14 Feb 2018 09:09:13 +0000
Message-ID: <34956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34956
X-GitHub-Login: yuriaisaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Caffe2 is a lightweight, modular, and scalable deep learning framework developed at Facebook.
It is a successor to the widely used Caffe framework, and provides both C++ and Python APIs.

Requests for review:

(1) package location

I've tentatively put the package to `pkgs/development/library/science/math`,
although it might fit nicer to `pkgs/development/library/science/machine-learning`
if there's such a directory.

Notes:
- There's a directory named `pkgs/applications/science/machine-learning/`
- `caffe` resides in: `pkgs/applications/science/math/`
- Other major deep learning frameworks (notably `tensorflow` & `pytorch`) are registered as python packages.

(2) CUDA issues

- Caffe2 v0.8.1 (the version packaged in this PR) does not officially support Cuda Toolkit9
- Cuda Toolkit8 does not officially support gcc6
- Caffe2/CPU v0.8.1 compiles and seems to work fine both with gcc5 and gcc6.
- I haven't been able to compile Caffe2/GPU v0.8.1 with Cuda Toolkit8 and gcc5.5 from `18.03pre` (`overrideCC stdenv pkgs.gcc5`). It compiles (and seems to work fine) with Cuda Toolkit8 and gcc5.4 from `release-17.09`.
- The errors from Caffe2/GPU v0.8.1 with Cuda Toolkit8 and gcc5.5 seems to be arising from AVX intrinsics, e.g.:
  ```
  Building NVCC (Device) object caffe2/CMakeFiles/Caffe2_GPU.dir/utils/Caffe2_GPU_generated_math_gpu.cu.o
  /nix/store/0l7rjsr59d7l8pr0gxvf37jx8gnva5fi-gcc-5.5.0/lib/gcc/x86_64-unknown-linux-gnu/5.5.0/include/avx512fintrin.h(9220): error: argument of type "const void *" is incompatible with parameter of type "const float *"
  ```###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34956
base-commit: dafdaa98a5c35e08a9deeabfb7c5d08c10271c3c
