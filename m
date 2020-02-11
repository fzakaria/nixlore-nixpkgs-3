From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How should we build packages with clang and OpenMP?
Date: Tue, 11 Feb 2020 11:07:22 +0000
Message-ID: <79818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79818
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When built with `clangStdenv` (or any `llvmPackages*.stdenv`), many packages fail on include of `<omp.h>`.

Adding `llvmPackages.openmp` to the `buildInputs` fixes it.

Should `openmp` be in these stdenvs https://github.com/NixOS/nixpkgs/blob/6a9ba2f5f483028f5a111862765b8bb9b8a2ed00/pkgs/development/compilers/llvm/7/default.nix#L58-L76

by default?

Or would that be technically incorrect?

Otherwise, how should one conditionally include the correct version of `openmp`? One can check `stdenv.cc.isClang`, but then how to pick which `llvmPackages*.openmp` version to use?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79818
