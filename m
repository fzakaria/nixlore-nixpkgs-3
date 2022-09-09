From: "danielbarter" <danielbarter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove NIX_CFLAGS_COMPILE where possible
Date: Fri, 09 Sep 2022 14:40:04 +0000
Message-ID: <79303.c1242059325@nixpkgs.nixlore.dev>
In-Reply-To: <79303@nixpkgs.nixlore.dev>
References: <79303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79303#issuecomment-1242059325
X-GitHub-Login: danielbarter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been thinking about this a little recently, and I personally don't have any issue with the `NIX_CFLAGS_COMPILE` pattern. Yes, it is quite different to how things work on say, debian, but its kind of a drop in the bucket. I do feel like we could do some work to improve how we are setting it though. For example, given a `shell.nix` like
```
with (import <nixpkgs> {});

(mkShell.override {stdenv = llvmPackages.stdenv;}) {
  buildInputs = [
    cmake
    gtest
    python3
    python3Packages.pybind11
  ];
}
```
the resulting `NIX_CFLAGS_COMPILE` is
```
-frandom-seed=546fwp0217 
-isystem /nix/store/34x96xyjic8dwq51bnvm4x844pp5x01w-compiler-rt-libc-11.1.0-dev/include
-isystem /nix/store/d1mprylqwl2lgjg7ng7svz3ryvf5m563-gtest-1.11.0-dev/include 
-isystem /nix/store/pn7863n7s2p66b0gazcylm6cccdwpzaf-python3-3.9.13/include 
-isystem /nix/store/1b3x0mc9n5fjl5lwnp55r7lhkllyyrda-python3.9-pybind11-2.9.2/include 
-isystem /nix/store/34x96xyjic8dwq51bnvm4x844pp5x01w-compiler-rt-libc-11.1.0-dev/include
-isystem /nix/store/d1mprylqwl2lgjg7ng7svz3ryvf5m563-gtest-1.11.0-dev/include 
-isystem /nix/store/pn7863n7s2p66b0gazcylm6cccdwpzaf-python3-3.9.13/include
-isystem /nix/store/1b3x0mc9n5fjl5lwnp55r7lhkllyyrda-python3.9-pybind11-2.9.2/include
```
As you can see, we are getting all the `-isystem` includes twice. Moreover, I feel like there are a bunch of standard header locations which I often end up passing into build systems and clangd via my own environment variable:
```
  CLANGD_PATH = builtins.concatStringsSep ":" [
    # C++ stdlib headers
    "${llvmPackages.libcxx.dev}/include/c++/v1"
    # libc headers
    "${clang.libc_dev}/include"
    # compiler specific headers like AVX headers
    "${clang}/resource-root/include"
  ];
```
which evaluates to
```
$ echo $CLANGD_PATH
/nix/store/i3zvlj1ig56ifdh805j2b7vk2cxd6bwy-libcxx-11.1.0-dev/include/c++/v1:
/nix/store/k3d8wqlsnmm5270zd19cbs26g7wifxj6-glibc-2.34-210-dev/include:
/nix/store/dk8bcp4cn373yci93xp94nl66pvsy0ap-clang-wrapper-11.1.0/resource-root/include
```
On my current system. It would be nice to add these to `NIX_CFLAGS_COMPILE`
