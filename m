From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] darwin: R: add needed inputs and flags
Date: Mon, 26 Oct 2015 12:57:42 +0000
Message-ID: <10623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10623
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Needed to disalbe tcltk on darwin. Could not figure out, why it fails in tests with:

```
> require('tcltk')
Loading required package: tcltk
Error : .onLoad failed in loadNamespace() for 'tcltk', details:
  call: dyn.load(file, DLLpath = DLLpath, ...)
  error: unable to load shared object '/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-R-3.2.2.drv-0/R-3.2.2/library/tcltk/libs/tcltk.so':
  dlopen(/private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-R-3.2.2.drv-0/R-3.2.2/library/tcltk/libs/tcltk.so, 10): Library not loaded: /nix/store/c2cbzc12azf3in7pcvk5c92j6kp6i4iv-tk-8.6.4/lib:/nix/store/wq6iqsri9g0bdg2a9w9a42appspdynma-tcl-8.6.4/lib/libtk8.6.dylib
  Referenced from: /private/var/folders/y6/2zdynm9x3nv6sq5p6780dwdc0000gn/T/nix-build-R-3.2.2.drv-0/R-3.2.2/library/tcltk/libs/tcltk.so
  Reason: image not found
```

Needed to add tzdata to use it instead of hardcoded zoneinfo paths on darwin.

This still has runtime issues on darwin. Rscript works, but R console segfaults on start.

To test this on darwin, also gfortran should be fixed, e.g. https://github.com/NixOS/nixpkgs/pull/10532

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10623
base-commit: 2b7b3aa5e08812f9f176bc910ecc4671e27256b0
