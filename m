From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Sun, 29 Dec 2019 17:08:32 +0000
Message-ID: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds [poetry2nix](https://github.com/nix-community/poetry2nix) to nixpkgs and uses it to re-package `poetry`.

This new poetry derivation has a number of advantages over the old one:
- "Vendored" dependencies
Prevents clashes between nixpkgs `poetry` and projects dependencies
- Uses `poetry`'s own lock files
This ensures a well-tested set of dependencies.
- Should be _much_ easier to keep up-to-date

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @zimbatm @gilligan @andir

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76646
base-commit: 1c9af6e7c127799ed9c80303e9cc5da990a95d42
