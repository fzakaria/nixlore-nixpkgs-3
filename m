From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] ocamlPackages: jackline: switch to mirage-crypto and update dependencies
Date: Mon, 13 Apr 2020 11:31:31 +0000
Message-ID: <85142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85142
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Jackline and a few of the packages it depends on recently switched to mirage-crypto (a fork of nocrypto integrated with RNG code and using dune), so I figured I add the packages and update the packages that switched. This also lead to quite a long list of packages that had to be added.

For the mirage packages I mostly left out the subpackages that were intended for usage in Xen Unikernel, because we haven't yet packaged the related packages for `ocamlPackages` yet (i. e. mirage-runtime …). Let me know if I accidentally went something out erroneously.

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

cc @vbgl

---
GitHub: https://github.com/NixOS/nixpkgs/pull/85142
base-commit: 5f814bf9cc466be415d784a9cbf0fbae65428c24
