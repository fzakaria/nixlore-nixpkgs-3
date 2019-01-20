From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin llvm failure on staging-next
Date: Sun, 20 Jan 2019 12:32:06 +0000
Message-ID: <54370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54370
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

cargo-release on hydra: https://hydra.nixos.org/build/87632918. The error from the llvm build:
> [ 88%] Building CXX object unittests/ADT/CMakeFiles/ADTTests.dir/OptionalTest.cpp.o
/tmp/nix-build-llvm-7.0.1.drv-0/llvm/unittests/ADT/OptionalTest.cpp:522:1: error: static_assert failed "Should be trivially copyable"
static_assert(std::is_trivially_copyable<Optional<int>>::value,
^             ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.

> ❯ git log --format=%H origin/master..origin/staging-next --grep llvm
6d3ed732f8b7f712766a0dcb66ffa3cc2842a090
946be0ed9943c31071e84f657f1515ae63389d23
d6f401e132ebc9083c64dc2d7a7574344c49a9c9
f64843f0f7c0f90396a4d2794050dbd342a40358
5e2ac7e5fd246dfca0ec403617f27ec68a4a24ac
3054cbd3f2d80ba04bd7142bbff122d314c8c167

cc @NixOS/darwin-maintainers

ping https://github.com/NixOS/nixpkgs/pull/54306

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54370
