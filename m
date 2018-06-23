From: "bennyandresen" <bennyandresen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Emacs cask version update and wrapper
Date: Sat, 23 Jun 2018 11:09:09 +0000
Message-ID: <42419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42419
X-GitHub-Login: bennyandresen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
emacsPackages.cask was updated to 0.8.4
cask was not properly executing the cask script, but rather https://github.com/AdrieanKhisbe/cask-package-toolset.el which is an "add-on"

We should review if a top-level cask even has a reason for existing.

emacsPackage.cask can be installed and works fine (has bin/)
emacsPackageNg.cask can be installed but lacks bin/

I've now adapted the top-level cask wrapper to reference emacsPackages.cask but I'm quite sure this reference won't update when emacsPackages.cask is updated. Only a reinstall/install will properly fix it, AFAICS.

Maintainers of the packages notificaiton:
@bendlas @jgeerds

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42419
base-commit: 59daa4fd629f7e6547bdff047d9759c353f29067
