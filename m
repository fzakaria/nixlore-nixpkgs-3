From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux: recent kernel fails to build
Date: Tue, 27 Feb 2018 13:39:39 +0000
Message-ID: <35849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35849
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In fda4b93cd4fd3 (master) I get:
```
/tmp/nix-build-ena-1.5.0-4.15.6.drv-0/source/kernel/linux/ena/ena_netdev.c: In function 'ena_refill_rx_bufs':
/tmp/nix-build-ena-1.5.0-4.15.6.drv-0/source/kernel/linux/ena/ena_netdev.c:544:12: error: '__GFP_COLD' undeclared (first use in this function); did you mean '__GFP_COMP'?
            __GFP_COLD | GFP_ATOMIC | __GFP_COMP);
            ^~~~~~~~~~
            __GFP_COMP
compilation terminated due to -Wfatal-errors.
make[4]: *** [/nix/store/qvnq0i6mm783cqzw6z7ll7gs7szqlnjf-linux-4.15.6-dev/lib/modules/4.15.6/source/scripts/Makefile.build:317: /tmp/nix-build-ena-1.5.0-4.15.6.drv-0/source/kernel/linux/ena/ena_netdev.o] Error 1
make[3]: *** [/nix/store/qvnq0i6mm783cqzw6z7ll7gs7szqlnjf-linux-4.15.6-dev/lib/modules/4.15.6/source/Makefile:1509: _module_/tmp/nix-build-ena-1.5.0-4.15.6.drv-0/source/kernel/linux/ena] Error 2
make[2]: *** [Makefile:146: sub-make] Error 2
make[1]: *** [Makefile:24: __sub-make] Error 2
make[1]: Leaving directory '/nix/store/qvnq0i6mm783cqzw6z7ll7gs7szqlnjf-linux-4.15.6-dev/lib/modules/4.15.6/build'
make: *** [Makefile:19: all] Error 2
builder for ‘/nix/store/hdkpx9n7ygd15vff22nzwdji12nwl14w-ena-1.5.0-4.15.6.drv’ failed with exit code 2
```

### Steps to reproduce
Use `pkgs.linuxPackages_latest`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.13.4, NixOS, 17.09.git.39cd40f (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-17.09.2182.7f6f0c49f0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35849
