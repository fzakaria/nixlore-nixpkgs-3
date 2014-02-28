From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: library dependency not found after removal of LD_LBRARY_PATH hack
Date: Fri, 28 Feb 2014 09:28:37 +0000
Message-ID: <1851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1851
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I remember why I set LD_LIBRARY_PATH.
If I set LD_LIBRARY_PATH I'll get a `segmentation fault`

If I don't set it when I run my self compiled version of mozart oz I get this:
this is not a nixpkg but I'd like to make it one.

```
$ ozc
/home/stewart/oz/bin/ozemulator: error while loading shared libraries: libboost_program_options.so.1.55.0: cannot open shared object file: No such file or directory
```

I have no idea how to resolve this.

This is my cmake command Iuse to build oz:
`cmake -DCMAKE_BUILD_TYPE=Release -DGTEST_SRC_DIR=../../externals/gtest -DGTEST_BUILD_DIR=../gtest-debug -DLLVM_SRC_DIR=~/.nix-profile/include/llvm -DLLVM_BUILD_DIR=~/.nix-profile/ -DCLANG_BUILD_DIR=~/.nix-profile/include -DCLANG_SRC_DIR=~/.nix-profile/ -DMOZART_BOOST_USE_STATIC_LIBS=OFF -DBOOST_INCLUDEDIR=~/.nix-profile/include -DBOOST_LIBRARYDIR=~/.nix-profile/lib -DMOZART_GENERATOR_FLAGS="-I/home/stewart/.nix-profile/include/c++/4.8.2;-I/home/stewart/.nix-profile/include/c++/4.8.2/x86_64-unknown-linux-gnu;-I/home/stewart/.nix-profile/include" -DCMAKE_INSTALL_PREFIX=~/oz ../../mozart2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1851
