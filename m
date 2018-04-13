From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpy2: unbreak build
Date: Fri, 13 Apr 2018 12:49:07 +0000
Message-ID: <38814.c381124853@nixpkgs.nixlore.dev>
In-Reply-To: <38814@nixpkgs.nixlore.dev>
References: <38814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38814#issuecomment-381124853
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38814&attempt_id=88802c59-2981-4068-8d52-f65a387d0622)

Attempted: python3Packages.rpy2, python2Packages.rpy2

Partial log (click to expand)
```
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
builder for '/nix/store/qvi4mqrhd24rg959ap22nhzi39a4hghk-python2.7-rpy2-2.8.2.drv' failed with exit code 1
16 warnings generated.
clang -bundle -undefined dynamic_lookup build/temp.macosx-10.6-x86_64-3.6/./rpy/rinterface/_rinterface.o -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -L/nix/store/30ybba9ahl77j4yah49c210g9bnhcpgp-R-3.4.4/lib/R/lib -L/nix/store/sm6n6vgc3gy064nnvc49b5g8a6n2cn8h-python3-3.6.5/lib -Lbuild/temp.macosx-10.6-x86_64-3.6 -L/nix/store/zl3vsrqfwx4xvxagdrdqav73yl53cxps-libc++-5.0.1/lib -L/nix/store/30ybba9ahl77j4yah49c210g9bnhcpgp-R-3.4.4/lib/R/lib -lR -lpcre -llzma -lbz2 -lz -lm -liconv -licuuc -licui18n -lr_utils -o build/lib.macosx-10.6-x86_64-3.6/rpy2/rinterface/_rinterface.cpython-36m-darwin.so
ld: library not found for -liconv
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
error: command 'clang' failed with exit status 1
builder for '/nix/store/jwfs8z63fdhy29xks6myqf40yclg5s78-python3.6-rpy2-2.8.2.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/jwfs8z63fdhy29xks6myqf40yclg5s78-python3.6-rpy2-2.8.2.drv', '/nix/store/qvi4mqrhd24rg959ap22nhzi39a4hghk-python2.7-rpy2-2.8.2.drv' failed
```
