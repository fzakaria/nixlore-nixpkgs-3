From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.base_4_12_0_0 broken
Date: Thu, 10 Oct 2019 17:10:30 +0000
Message-ID: <70920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70920
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

haskellPackages.base_4_12_0_0 is broken.

## Build log

```
these derivations will be built:
  /nix/store/0c6qrncb50niji76xhrd6gw94rcvcavv-base-4.12.0.0.drv
building '/nix/store/0c6qrncb50niji76xhrd6gw94rcvcavv-base-4.12.0.0.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/8fil9jim41clgkfbchn8yq14azgbr1zd-ghc-8.6.5.
unpacking sources
unpacking source archive /nix/store/b5n58gi6l70bmb35wmjbqv8d6m963y9r-base-4.12.0.0.tar.gz
source root is base-4.12.0.0
setting SOURCE_DATE_EPOCH to timestamp 1537738361 of file base-4.12.0.0/Unsafe/Coerce.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/build/setup-package.conf.d -j4 -threaded

GHC/Float.hs:32:2: error:
     fatal error: ieee-flpt.h: No such file or directory
     #include "MachDeps.h"
      ^~~~~~~~~~~~~
   |
32 | #include "MachDeps.h"
   |  ^
compilation terminated.
`cc' failed in phase `C pre-processor'. (Exit code: 1)
builder for '/nix/store/0c6qrncb50niji76xhrd6gw94rcvcavv-base-4.12.0.0.drv' failed with exit code 1
error: build of '/nix/store/0c6qrncb50niji76xhrd6gw94rcvcavv-base-4.12.0.0.drv' failed
```

**Steps to reproduce**

`nix-build -A haskellPackages.base_4_12_0_0 --arg config '{ allowBroken = true; }'`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.46, NixOS, 19.03.172764.50d5d73e22b (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173582.df7e351af91"`
 - nixpkgs: `/run/current-system/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70920
