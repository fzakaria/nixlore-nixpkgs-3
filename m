From: "mstone" <mstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] darwin: R: provide gettext and gfortran as buildInputs on Darwin.
Date: Fri, 22 Jul 2016 19:19:20 +0000
Message-ID: <17181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17181
X-GitHub-Login: mstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

As discussed in https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-172375342 and #16240, many R modules fail to build on Darwin without the libraries and compilers provided by these packages. For example:
```
mkdir test; cd test; cat > default.nix <<EOF
{ pkgs ? import <nixpkgs> {} }:
with pkgs; stdenv.mkDerivation {
    name = "foo";
    buildInputs = [
        (rWrapper.override {
            packages = with rPackages; [
                RSQLite
            ];
        })
    ];
}
EOF
nix-shell default.nix
```
produces errors like
```
clang -dynamiclib -Wl,-headerpad_max_install_names -undefined dynamic_lookup -single_module -multiply_defined suppress -L/nix/store/8j7am1c7hdidln6amwi0y22kzkgbx1cq-R-3.2.3/lib/R/lib -o KernSmooth.so blkest.o cp.o dgedi.o dgefa.o dgesl.o init.o linbin.o linbin2D.o locpoly.o rlbin.o sdiag.o sstdiag.o -L/nix/store/gq8xdkq2vqp1smcygy1rixxaxzlvmg6b-openblas-0.2.17/lib -lopenblas -L/nix/store/j0hsa3qkivfvl05qhijdb9winvbby1iv-gfortran-5.1.0/lib/gcc/x86_64-apple-darwin15.0.0/5.1.0 -lgfortran -lquadmath -lm -L/nix/store/j0hsa3qkivfvl05qhijdb9winvbby1iv-gfortran-5.1.0/lib/gcc/x86_64-apple-darwin15.0.0/5.1.0 -lgfortran -lquadmath -lm -L/nix/store/8j7am1c7hdidln6amwi0y22kzkgbx1cq-R-3.2.3/lib/R/lib -lR -lintl -Wl,-framework -Wl,CoreFoundation
ld: library not found for -lgfortran
clang-3.7: error: linker command failed with exit code 1 (use -v to see invocation)
make: *** [/nix/store/8j7am1c7hdidln6amwi0y22kzkgbx1cq-R-3.2.3/lib/R/share/make/shlib.mk:6: KernSmooth.so] Error 1
ERROR: compilation failed for package 'KernSmooth'
```
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

As discussed in #10623 and #16240, many R modules fail to build on Darwin without the
libraries and compilers provided by these packages.

For more detail, please see comment:

  https://github.com/NixOS/nixpkgs/pull/10623#issuecomment-172375342

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17181
base-commit: 575e0e27b146ea20b4d5274ea496e5d838e39273
