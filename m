From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix perl DBI package, missing \t in Makefile
Date: Thu, 29 Nov 2018 16:59:23 +0000
Message-ID: <51239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51239
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the problem below:
```
  9989 Generating a Unix-style Makefile
  9990 Writing Makefile for DBD::SQLite
  9991 no configure script, doing nothing
  9992 building
  9993 build flags: SHELL=/nix/store/06vmwfva8phjx2s8a53xvq0p062kyqsf-bash-4.4-p23/bin/bash
  9994 Makefile:1086: *** missing separator.  Stop.
  9995 builder for '/nix/store/2jqpkrf81vlfn9p7h94wrzyawzbp068w-perl5.28.0-DBD-SQLite-1.58-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 2
  9996 error: build of '/nix/store/2jqpkrf81vlfn9p7h94wrzyawzbp068w-perl5.28.0-DBD-SQLite-1.58-armv7l-unknown-linux-gnueabihf.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51239
base-commit: 9b81c7e455c278a45db0f6c21d7e16bb0ff9bf37
