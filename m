From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lxqt: use qt5's mkDerivation
Date: Sat, 27 Jul 2019 22:06:47 +0000
Message-ID: <65482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65482
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### Motivation for this change
Wrap lxqt applications https://github.com/NixOS/nixpkgs/issues/65399 https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-515706258

LXQT now starts in a vm for me, however there seems to be something up with the
theme and or icons.

#### Appearance before wrapQtAppsHook
![Screenshot from 2019-07-27 17 30 32](https://user-images.githubusercontent.com/28888242/61999877-eed58900-b098-11e9-9290-2fbc0e1f4a68.png)

#### Appearance after wrapQtAppsHook
![Screenshot from 2019-07-27 17 32 12](https://user-images.githubusercontent.com/28888242/61999878-f301a680-b098-11e9-9d6f-9ee0648abd23.png)

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/65482
base-commit: 8b56d205b2e1fa88f21b6b0aa0c709a5b7d4e8ce
