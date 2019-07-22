From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] deepin: use qt5.mkDerivation where needed, cleanup wrappers
Date: Mon, 22 Jul 2019 03:43:09 +0000
Message-ID: <65248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65248
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Commit Message

This switches a majority of the applications to using `qt5.mkDerivation`
which automatically adds `wrapQtAppsHook`.

In certain places, where GLib and gtk intersect with Qt, we
also needed to use `wrapGAppsHook` . In these cases there will be
multiple wrappers.

###### Motivation for this change
Something we should be doing.

It would be best to test this with #63813, and I also believe it will make
the `lightdm-deepin-greeter` module function as expected.

**Edit**: `lightdm-deepin-greeter` appears to work as expected with this.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65248
base-commit: 2b350d16efab2dd2acc40dd6f1b2da7c390c199f
