From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix androidndk "ensure unaffected test"
Date: Wed, 01 Aug 2018 20:29:45 +0000
Message-ID: <44308.c409711624@nixpkgs.nixlore.dev>
In-Reply-To: <44308@nixpkgs.nixlore.dev>
References: <44308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44308#issuecomment-409711624
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44308&attempt_id=38f64261-99d4-48ce-a4e4-1fcb66a31859)

Attempted: libapparmor, libgcrypt, libtasn1, llvm, lzip

Partial log (click to expand)
```
Dependee "/build/llvm/build/CMakeFiles/CMakeDirectoryInformation.cmake" is newer than depender "/build/llvm/build/CMakeFiles/check-all.dir/depend.internal".
Scanning dependencies of target check-all
make[3]: Leaving directory '/build/llvm/build'
make -f CMakeFiles/check-all.dir/build.make CMakeFiles/check-all.dir/build
make[3]: Entering directory '/build/llvm/build'
[100%] Running all regression tests
/nix/store/l3ggfcs45wa8n14j7hrgc2hfz3shhr36-python-2.7.15/bin/python2.7 /build/llvm/utils/lit/lit.py -sv --param llvm_site_config=/build/llvm/build/test/lit.site.cfg --param llvm_unit_site_config=/build/llvm/build/test/Unit/lit.site.cfg /build/llvm/build/test
-- Testing: 21449 tests, 4 threads --
building of '/nix/store/wd5h0daw45q789ihf014mnqcpc623div-llvm-5.0.2.drv' timed out after 1800 seconds
error: build of '/nix/store/wd5h0daw45q789ihf014mnqcpc623div-llvm-5.0.2.drv' failed
```
