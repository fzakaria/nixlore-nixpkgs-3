From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin: R: add needed inputs and flags
Date: Sun, 17 Jan 2016 20:09:21 +0000
Message-ID: <10623.c172375342@nixpkgs.nixlore.dev>
In-Reply-To: <10623@nixpkgs.nixlore.dev>
References: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-172375342
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do have issues with the merged version, but I may not have time to check the deeper any time soon (I moved mostly to NixOS because of all the issues with Nix on darwin...)

```
clang -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -single_module -multiply_defined suppress -L/nix/store/23p63gjq2k9zv0cd2n9xpgznv01q7bz7-R-3.2.3/lib/R/lib -L/nix/store/8gwqwvn2k1nfvnw3xz4n5ymg5gdmgpg5-clang-3.7.0/lib -o KernSmooth.so blkest.o cp.o dgedi.o dgefa.o dgesl.o init.o linbin.o linbin2D.o locpoly.o rlbin.o sdiag.o sstdiag.o -L/nix/store/gwp0n69pydipz45g6nsfisii6y80xf6d-openblas-0.2.15/lib -lopenblas -L/nix/store/az5wmbaggrn5xmvgykzfn7wnjzxcq1kv-gfortran-5.1.0/lib/gcc/x86_64-apple-darwin15.0.0/5.1.0 -lgfortran -lquadmath -lm -L/nix/store/az5wmbaggrn5xmvgykzfn7wnjzxcq1kv-gfortran-5.1.0/lib/gcc/x86_64-apple-darwin15.0.0/5.1.0 -lgfortran -lquadmath -lm -L/nix/store/23p63gjq2k9zv0cd2n9xpgznv01q7bz7-R-3.2.3/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
ld: library not found for -lgfortran
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
/nix/store/23p63gjq2k9zv0cd2n9xpgznv01q7bz7-R-3.2.3/lib/R/share/make/shlib.mk:6: recipe for target 'KernSmooth.so' failed
make: *** [KernSmooth.so] Error 1
ERROR: compilation failed for package 'KernSmooth'
* removing '/nix/store/s813h3w5rkkm2wdnfn1zc75p65fhv91f-r-KernSmooth-2.23-15/library/KernSmooth'
builder for ‘/nix/store/h3v1ilw2pcbxihx2dxn4wy4xpc4lx2pw-r-KernSmooth-2.23-15.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/fyba767lj6jcs3gs4p3vngj9d4i5cx5a-R-3.2.3-wrapper.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/fyba767lj6jcs3gs4p3vngj9d4i5cx5a-R-3.2.3-wrapper.drv’ failed
```
