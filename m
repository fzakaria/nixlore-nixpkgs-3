From: "ryan4729" <ryan4729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qscintilla: add qtmacextras to propagatedBuildInputs on darwin
Date: Sun, 05 May 2019 18:12:49 +0000
Message-ID: <61001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61001
X-GitHub-Login: ryan4729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I found that `qgis` failed to build on macOS because `python3Packages.qscintilla-qt5` was failing. The problem was that `qtmacextras` needs to be in the `buildInputs` of `python3Packages.qscintilla-qt5`. This change adds `qtmacextras` to `propagatedBuildInputs` of `qscintilla`. I wasn't sure if this is the right change, or if I should add `qtmacextras` directly to `python3Packages.qscintilla-qt5`.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61001
base-commit: 1c137e36ea91880eb1f7ec9bcdf1bc3347be2621
