From: "jbboehr" <jbboehr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] php: fix compilation when ldap header exists on host system
Date: Sat, 04 Nov 2017 00:02:58 +0000
Message-ID: <31216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31216
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Fixes #20491 - compilation fails when ldap.h exists on the host system and sandboxing is disabled. This fix works by tricking the configure script into not checking `/usr` and `/usr/local` which then falls back on the environment variables:
 https://github.com/php/php-src/blob/d3fa900780994ae812b5314900556a7f1bfb916e/ext/ldap/config.m4#L97
###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/31216
base-commit: 0ce1067b18af17a8a7a36b4570814adbbb8e516c
