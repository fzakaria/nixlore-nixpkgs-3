From: "mpoquet" <mpoquet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] simgrid: 3.21 -> 3.22.2
Date: Mon, 13 May 2019 17:22:09 +0000
Message-ID: <61462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change
Keep nixpkgs's SimGrid up-to-date.

This commit does the following.
- Update git repository. The SimGrid team uses Framagit more than GitHub now, and intermediate releases (as this one, 3.22.2) are not available on GitHub.
- In checkPhase, explicitly compile test binaries thanks to `make tests`. This is now required as calling `make` without parameter no longer build test binaries.
- Fix broken documentation link.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distribution (Arch + Nix)
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61462
base-commit: c34ba30888a60065f3de99037625019a5a7d1227
