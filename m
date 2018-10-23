From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: numpy-mkl: undefined symbol: omp_get_num_procs
Date: Tue, 23 Oct 2018 13:04:23 +0000
Message-ID: <48876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48876
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

@bhipple @FRidh regarding the latest numpy mkl addition. The `numpy-mkl` in (currently in `staging`) fails when running "python: symbol lookup error: /nix/store/5in4rmhq0829zr675k203zqli8dvn77n-mkl-2019.0.117/lib/libmkl_intel_thread.so: undefined symbol: omp_get_num_procs"

### Steps to reproduce

default.nix
```
{ pkgs ? import <nixpkgs> { config = { allowUnfree = true; }; } }:

let numpy-mkl = pkgs.python3Packages.numpy.override {
      blas = pkgs.mkl;
    };
in
pkgs.mkShell {
  buildInputs = [ numpy-mkl ];

}
```
```
nix-shell --run "python -c 'import numpy as np; a = np.random.random((100, 100)); a.dot(a)'"
```
```
python: symbol lookup error: /nix/store/5in4rmhq0829zr675k203zqli8dvn77n-mkl-2019.0.117/lib/libmkl_intel_thread.so: undefined symbol: omp_get_num_procs
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.70, NixOS, 19.03pre-git (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - nixpkgs: `/nix/store/jaa863bvx6cjdvgbmyzjl3792d1ynpcn-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48876
