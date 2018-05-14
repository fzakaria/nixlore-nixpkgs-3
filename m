From: "arcadio" <arcadio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_0/1]_nixos:_stumpwm:_switch_from_package_marked_as_broke?= =?utf-8?q?n_to_working_quick=E2=80=A6?=
Date: Mon, 14 May 2018 14:09:00 +0000
Message-ID: <40501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40501
X-GitHub-Login: arcadio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixos: stumpwm: switch from package marked as broken to working quicklisp package

###### Motivation for this change

`services.xserver.windowManager.stumpwm.enable` is currently not working as it uses a stumpwm package explicitly marked as broken (`pkgs.stumpwm`). This pull request simply switches to an alternative stumpwm package (`pkgs.lispPackages.stumpwm`) already in NixPkgs, and which is not broken. Furthermore, this package has been built using quicklisp and, arguably, should be the preferred option.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40501
base-commit: 640c9779968bb98a047aa2d59770a7d3daa35871
