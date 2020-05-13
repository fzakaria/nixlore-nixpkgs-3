From: "Gaelan" <Gaelan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nss: fix building for aarch32 on aarch64
Date: Wed, 13 May 2020 16:34:08 +0000
Message-ID: <87748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87748
X-GitHub-Login: Gaelan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are two ways to build a package for aarch32 on an aarch64 machine:
```
nix-build . --argstr system armv6l-linux -A nss # with armv6l-linux in extraPlatforms
nix-build . --arg crossSystem '(import <nixpkgs> {}).lib.systems.examples.raspberryPi' -A nss
```Previously, NSS failed to build with both methods: when using extraPlatforms, things failed because NSS includes an armv8-specific file (presumably based on the result of `uname`); when cross compiling, NSS's build system expects to receive an architecture name of `arm` (not `armv6l` or whatever), so was failing to include some arch-specific code and failed with a linker error. Although my examples used armv6l, these issues occur on armv7l as well.

This PR fixes those things by a) always passing the arch, even when not cross-compiling, and b) special-cases aarch32 to always pass in an arch of `arm`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/87748
base-commit: 404fe35d6517e7059102953fa5096850cbe08269
