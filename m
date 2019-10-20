From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tree-wide: inherit yarn2nix from yarn2nix-moretea
Date: Sun, 20 Oct 2019 20:41:24 +0000
Message-ID: <71468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71468
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

There are a few reasons for doing this:
- It's unintuitive that you have do to "nix-shell -p yarn2nix-moretea.yarn2nix" to get yarn2nix
- The other project using this name has not been updated in months and is not currently used anywhere in nixpkgs
- The yarn2nix command line program is not currently built by Hydra because it does not recurse into the pkgs.yarn2nix-moretea attribute set, which is very annoying. (could also be fixed by enabling recursion for this)

The yarn2nix-moretea attribute set is still left in the tree for easy overriding with custom yarn/nodejs versions.
These changes should not change any derivations.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @alyssais

---
GitHub: https://github.com/NixOS/nixpkgs/pull/71468
base-commit: 937ec235b7aa22dbfc1c9271153b43448141570d
