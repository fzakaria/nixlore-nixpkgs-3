From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Builds use C-specific flags during Fortran builds
Date: Fri, 07 Jul 2017 16:07:27 +0000
Message-ID: <27218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27218
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Building Fortran projects currently leads to a massive amount of warning messages

```
f951: Warning: command line option '-Wformat=1' is valid for C/C++/ObjC/ObjC++ but not for Fortran
f951: Warning: command line option '-Wformat-security' is valid for C/C++/ObjC/ObjC++ but not for Fortran
```

See e.g. [liblapack](https://hydra.nixos.org/build/55679482)'s log [output](https://nix-cache.s3.amazonaws.com/log/jpx140pabqf1n3xlbrpq6qaii1f0lfdm-liblapack-3.4.1.drv)
This is caused by the format hardening adding those flags to `NIX_CFLAGS_COMPILE`, which in turn is used also for Fortran builds.

This also leads to the breakage of a build system of one package I try to compile, as it expects `gfortran` not to produce any warnings for some tests.
I propose thus to disable $NIX_CFLAGS_COMPILE for fortran builds or to disable the format hardening for Fortran by default.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27218
