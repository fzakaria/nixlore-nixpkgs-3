From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rambox: fix hash
Date: Sat, 28 Dec 2019 17:34:57 +0000
Message-ID: <76618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76618
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Fixes the hash of the fixed-output derivation (for me) which fetches NPM-dependencies for `rambox`. fpletz told me that this hash appears to change from time to time, so before somebody merges this we should discuss the following questions:

* Is the hash I got reproducible? (I'd like to avoid that my change causes build failures on other setups)
* If that hash changes regularly: shouldn't we modify the build process (e.g. by explicitly pinning *all* dependencies with `yarn2nix`) to avoid that kind of issues in the future?

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @gnidorah (package maintainer), @zimbatm (who changed the hash the last time in 727c20f8e1afc0da494e83ced465bc8f65470df5)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76618
base-commit: 59b0ab21e798647c97327a11e46715cc2734210f
