From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Theano-cuda: init at 0.8.2
Date: Sun, 19 Jun 2016 09:31:09 +0000
Message-ID: <16334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16334
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is an extension of the existing python package `Theano-0.8.1` to add a functionality of running the code on an NVIDIA GPU. The minor upgrade to version 0.8.2 is required to provide compatibility with `libgpuarray--9998.0`. The `libgpuarray` package has a dependency on `clblas` which requires OpenCL 1.2. For this reason one needs to use `cudatoolkit-7.5` in place of `cudatoolkit-7.0`. 

The package builds fine with `python-3.5`, but many unit tests on GPU encounter a `Cannot allocate memory problem` error. The tests if one installs the package as `python34Pacakges.Theano-cuda` pass successfully:

``` bash
nix-shell -p pkgs.python34Packages.Theano-cuda
rm -rf ~/.theano
theano-test
```

Note that the `cuDNN` part of the tests requires a GPU of compute capability >= 3.0. 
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
GitHub: https://github.com/NixOS/nixpkgs/pull/16334
base-commit: 0243ccfbffaffa8cac669f5b80c28ee4bb5334e6
