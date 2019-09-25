From: "terlar" <terlar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Emacs: MELPA package updates
Date: Wed, 25 Sep 2019 18:42:45 +0000
Message-ID: <69425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69425
X-GitHub-Login: terlar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Melpa updates via update script

###### Motivation for this change
The current `recipes-archive-melpa.json` contains several "No space left on device" errors. Causing several packages to be broken. E.g. `cmake-mode`, `erlang`

This is the previous update:
- https://github.com/NixOS/nixpkgs/pull/69212

I did run the following command to verify there are no such issues now:
```
grep 'No space' pkgs/applications/editors/emacs-modes/recipes-archive-melpa.json
```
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

###### Notify maintainers

cc @adisbladis

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69425
base-commit: a28f136bdb445890a5a71da4409b1ddd3690d12d
