From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm4: unconditionally set triples, not just on musl.
Date: Sat, 23 Jun 2018 23:30:14 +0000
Message-ID: <42456.c399717391@nixpkgs.nixlore.dev>
In-Reply-To: <42456@nixpkgs.nixlore.dev>
References: <42456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42456#issuecomment-399717391
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42456&attempt_id=bb1bde4d-b9c2-4f3c-9e44-e82f6db32ecf)

Attempted: tests.cc-wrapper-libcxx-4, tests.cc-wrapper-clang-4

Partial log (click to expand)
```
[ 22%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/Analysis.cpp.o
[ 22%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/AssumptionCache.cpp.o
[ 22%] Building CXX object lib/Analysis/CMakeFiles/LLVMAnalysis.dir/BasicAliasAnalysis.cpp.o
building of '/nix/store/3kpdhxrwp51z0v0p7pkjy1q1sw8dghrq-llvm-4.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/289q198div0fy3z052pg7a9dwxr2p9ab-clang-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qm8g588yi1pzy5nd4caad8lg380wjy07-clang-manpages-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i2zmpbn1gsi47dhysfmkslyg8kahic02-clang-wrapper-4.0.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lrvx0qy6f4lrpm6zbisl8amfnh94v674-stdenv-darwin.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xh5p84p4gaz09p3hzn1ak1rgg9b1mr68-cc-wrapper-test.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/xh5p84p4gaz09p3hzn1ak1rgg9b1mr68-cc-wrapper-test.drv' failed
```
