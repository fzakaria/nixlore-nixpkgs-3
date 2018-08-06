From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] linux_testing_bcachefs: 4.15.2018.04.14 -> 4.15.2018.08.03
Date: Mon, 06 Aug 2018 03:42:39 +0000
Message-ID: <44533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44533
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Version bump, as requested by @Mic92 .
While `bcachefs-tools` compiles, fine, there's a problem with the kernel module that I'm not sure how to fix.
```
make: Entering directory '/build/bcachefs-e7a00a5'
make[1]: Entering directory '/build/bcachefs-e7a00a5/build'
  HOSTCC  scripts/basic/fixdep
  GEN     ./Makefile
  HOSTCC  scripts/kconfig/conf.o
  YACC    scripts/kconfig/zconf.tab.c
/bin/sh: bison: not found
make[2]: *** [scripts/Makefile.lib:217: scripts/kconfig/zconf.tab.c] Error 127
make[1]: *** [/build/bcachefs-e7a00a5/Makefile:514: defconfig] Error 2
make[1]: Leaving directory '/build/bcachefs-e7a00a5/build'
make: *** [Makefile:146: sub-make] Error 2
make: Leaving directory '/build/bcachefs-e7a00a5'
```
I also did a bit of a restructure.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44533
base-commit: 0da086860847d5379132fb07ad75da51dae15d81
