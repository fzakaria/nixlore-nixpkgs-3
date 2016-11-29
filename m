From: "tindzk" <tindzk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] keras: 1.0.3 -> 1.1.1
Date: Tue, 29 Nov 2016 18:11:23 +0000
Message-ID: <20798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20798
X-GitHub-Login: tindzk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This updates Keras and its dependencies to support the latest Python and CUDA versions.

As of now, only the TensorFlow backend can be used (requires #20794). When using the Theano backend, it crashes with the following message:

```bash
Using Theano backend.
ERROR (theano.sandbox.cuda): Failed to compile cuda_ndarray.cu: libcublas.so.8.0: cannot open shared object file: No such file or directory
WARNING (theano.sandbox.cuda): CUDA is installed, but device gpu0 is not available  (error: cuda unavailable)
```

Trying to set the missing paths, leads to a segmentation fault:

```bash
$ result/bin/bash
$ export CUDA_HOME=/nix/store/f4lxdw6pjbj40dic2p546nc05afqvgjx-cudatoolkit-8.0.44/
$ export LD_LIBRARY_PATH=/nix/store/f4lxdw6pjbj40dic2p546nc05afqvgjx-cudatoolkit-8.0.44/lib64/
$ python -m theano
*** Error in `python': free(): invalid pointer: 0x00007f42dd4fa380 ***
======= Backtrace: =========
/usr/lib/libc.so.6(+0x70c4b)[0x7f42fefb3c4b]
/usr/lib/libc.so.6(+0x76fe6)[0x7f42fefb9fe6]
/usr/lib/libc.so.6(+0x777de)[0x7f42fefba7de]
/Users/tim/.theano/compiledir_Linux-4.8--ARCH-x86_64-with-arch--3.5.2-64/cuda_ndarray/cuda_ndarray.so(_ZNSt6locale5_Impl16_M_install_facetEPKNS_2idEPKNS_5facetE+0x142)[0x7f42dd296ff2]
[...]
```

Would it be possible to create a "virtual" package `theano` with a boolean property `gpuSupport`? Right now, Keras pulls in the Keras package without GPU support.

I couldn't check whether the changes from `patchPhase` are still needed to support Python 3.

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20798
base-commit: fa4212e76340ca2d8b855a00d33aa90c15df7b94
