From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zathura: keep wrapper's WM_CLASS consistent with unwrapped binary
Date: Sat, 11 Aug 2018 17:49:55 +0000
Message-ID: <44909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44909
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

zathura's `WM_CLASS` property is inconsistent with what it was in the unwrapped zathura.
```
$ xprop | grep WM_CLASS
WM_CLASS(STRING) = ".zathura-wrapped_", ".zathura-wrapped_"
```
This makes some trouble when, in my case, adding a window rule for zathura in bspwm. I expected the following rule works:
```
bspc rule --add Zathura state=tiled
```
But actually I needed to do this:
```
bspc rule --add .zathura-wrapped_ state=tiled
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44909
base-commit: 94c6f1ba0ee02b5e322911420bef426618deec0a
