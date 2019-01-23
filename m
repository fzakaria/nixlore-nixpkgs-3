From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] [18.09] firefox 65
Date: Wed, 23 Jan 2019 18:13:31 +0000
Message-ID: <54505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54505
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the stable counterpart to #54504. It is a bit more intrusive and therefore targeted towards staging-18.09.

I had to bump the usual suspects (`nss`, `rust`) and a newcomer(?) icu in order to make Firefox happy with the system libraries we are providing.

The rust upgrade is just importing the current version of rust 1.31 from stable into the tree. It replaces the previously backported version 1.29. All the previous versions of Firefox (and derived packages) build fine using the bumped versions.

The latest / last commit in this branch (052bed9) should be dropped before this is being merged.

This PR just serves the purpose of putting the changes out there and collect some initial feedback on the approach I took here.

I rebuild all the Firefox packages and executed the nixos tests for firefox. No unexpected failures.

If the general feedback is positive we should merge this into staging-18.09 before 2019-01-29 to be able to build the upcoming release version on 18.09.

cc'ing the release managers @vcunat @samueldr
and @taku0

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [X] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54505
base-commit: a35ecf097358c067e7c2a0133dfec873577aee84
