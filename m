From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/lightdm-gtk-greeter: make it overridable by other greeters
Date: Sun, 12 Aug 2018 07:37:51 +0000
Message-ID: <44926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44926
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

So that we do not have to care about the order to import greeters modules: https://github.com/NixOS/nixpkgs/blob/bb3f7d14a17e88e4341872c55d8b32127c6f8101/nixos/modules/services/x11/display-managers/lightdm.nix#L70-L76

<s>Moreover, I added the second commit in which gtk greeter is disabled automatically if any other greeter is enabled.</s> Currently, every time when adding a greeter module, one has to add
```
services.xserver.displayManager.lightdm.greeters.gtk.enable = false;
```
in the config section. By this PR, no need to do it.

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44926
base-commit: 9fba490258e127b533c342562f008fb07f0fa960
