From: "riannucci" <riannucci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pyenchant: Fix for darwin/macOS
Date: Thu, 23 Jan 2020 01:08:04 +0000
Message-ID: <78341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78341
X-GitHub-Login: riannucci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This allows `pyenchant` to be installable on macOS again, which, in turn, will allow `pylint`
to also be installable.

###### Things done
  * Switches dependencies to enchant-2 (enchant-1 is not building on macOS). The existing $src (2.0.0) already has compatibility with enchant-2. 
  * Removes patch hack in favor of explicit $PYENCHANT_LIBRARY_PATH envvar

###### Testing
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

(Sorry for not ticking more boxes above; I just started using nix today and was trying to replace my use of homebrew as an exercise; I'll continue iterating on the testing items here.)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78341
base-commit: 385b9aee085b6c5af25f843eb577b14d2b029748
