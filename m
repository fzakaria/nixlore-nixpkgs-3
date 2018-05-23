From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm, top-level: Baby steps towards cross support
Date: Wed, 23 May 2018 05:27:39 +0000
Message-ID: <40961.c391224783@nixpkgs.nixlore.dev>
In-Reply-To: <40961@nixpkgs.nixlore.dev>
References: <40961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40961#issuecomment-391224783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40961&attempt_id=804bb258-af01-48ff-a228-6d53c0f9e6d3)

Attempted: llvm

Partial log (click to expand)
```
Dependee "/build/llvm/build/CMakeFiles/CMakeDirectoryInformation.cmake" is newer than depender "/build/llvm/build/CMakeFiles/check-all.dir/depend.internal".
Scanning dependencies of target check-all
make[3]: Leaving directory '/build/llvm/build'
make -f CMakeFiles/check-all.dir/build.make CMakeFiles/check-all.dir/build
make[3]: Entering directory '/build/llvm/build'
[100%] Running all regression tests
/nix/store/l9j2jsc9flrbmpf799nw9wdq59gpwms8-python-2.7.14/bin/python2.7 /build/llvm/utils/lit/lit.py -sv --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build/test
-- Testing: 21436 tests, 4 threads --
building of '/nix/store/ymm68lzgkawgpif7q4bnxh9x9pfzxkq4-llvm-5.0.1.drv' timed out after 1800 seconds
error: build of '/nix/store/ymm68lzgkawgpif7q4bnxh9x9pfzxkq4-llvm-5.0.1.drv' failed
```
