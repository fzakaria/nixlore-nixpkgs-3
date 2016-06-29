From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] cpp_ethereum: init at 1.2.9
Date: Wed, 29 Jun 2016 14:47:02 +0000
Message-ID: <16600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16600
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This package corresponds to a C++ implementation of `Ethereum` from the Umbrella project. The GUI support is disabled by default, but it is possible to build the binaries overriding the `null` values for `qtwebengine`, `qtbase`, and `qtdeclarative`, making use of #16561.    

The present PR includes several other packages which are required as dependencies for `cpp_ethereum-1.2.9`. The existing packages `jsoncpp` and `libjson_rpc_cpp` are upgraded to versions `1.7.2` and `0.6.0`, respectively, and the packages `argtable` and `libcpuid` are initialized. The original script for `libjson_rpc_cpp` is expecting `argtable2`, but the more recent `argtable3` seems to work fine. The package `jsoncpp` needs to be build with `-DBUILD_SHARED_LIBS=ON` flag passed to `cmake`.  

The packages `cudatoolkit` and `nvidia_x11` are taken by default as a reasonable choice to have an OpenCL implementation, but one should adjust this for non-CUDA architectures. 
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
GitHub: https://github.com/NixOS/nixpkgs/pull/16600
base-commit: 7d67a4da99b1c83ae7c9405d8f35a9727778982e
