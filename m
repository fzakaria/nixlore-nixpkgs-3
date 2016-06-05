From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] libgpuarray-cuda: init at -9998.0
Date: Sun, 05 Jun 2016 13:57:27 +0000
Message-ID: <15997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15997
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The `libgpuarray` package is required to run `Theano` on GPU. It has a dependency on the `clblas` library. The present pull request defines `libgpuarray` for the NVIDIA CUDA platform. It is built on top of `clblas-cuda`, the corresponding realization of `clblas` linked to the OpenCL implementation from `cudatoolkit`.

To run the tests after the installation of the package, drop yourself into a nix shell:

``` bash
nix-shell -p pkgs.libgpuarray-cuda
```

and run the script `libgpuarray_run_tests`. This should yield a list of available groups of tests. To select a group, provide the corresponding filename, for example:

``` bash
libgpuarray_run_tests test_blas.py
```

I have been able to run successfully all the tests on `Quadro 2000M`, up to those tests which are skipped. 

The git commit for the source code is chosen in such a way that it is compatible with Theano-0.8.2. I have been able to pass the `Theano` tests successfully on my machine after a natural upgrade from version 0.8.1. 

The tests for `clblas-cuda` are a little more problematic since the current `cudatoolkit` implements OpenCL only up to the version 1.2, but the package seems to work.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [X] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15997
base-commit: 690b27f9e980a3a7883f4eb28bfa4a243854f817
