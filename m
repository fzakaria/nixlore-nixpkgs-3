From: "kamilc" <kamilc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Linking problem when trying to install blas-hs Haskell package
Date: Fri, 29 Jun 2018 17:04:35 +0000
Message-ID: <42780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42780
X-GitHub-Login: kamilc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

It seems that there's a linking issue against `blas` when installing the `blas-hs` package. It further prevents other packages that depend on it from being installed, like e. g. `accelerate-blas`.

### Steps to reproduce

`nix-env -f "<nixpkgs>" -iA haskellPackages.blas-hs`

The output includes (among other lines):
```
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_zgeru'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_ctbmv'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_zdscal'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_zdotu_sub'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_dcopy'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_sdot'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_dtpmv'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_snrm2'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_dtrmm'
/tmp/nix-build-blas-hs-0.1.1.0.drv-0/blas-hs-0.1.1.0/dist/build/libHSblas-hs-0.1.1.0-X7ZXUHNQQT1vdl9g2JbAL-ghc8.2.2.so: undefined reference to `cblas_dtbmv'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.40, NixOS, 18.03.132336.ef74cafd3e5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42780
