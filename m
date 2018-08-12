From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] servant-sphinx-documentation: fix sha256sum
Date: Sun, 12 Aug 2018 20:14:15 +0000
Message-ID: <44948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44948
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Error build cachix -
```
nix build -f ~/nixpkgs cachix                                                                                                                                                                                                
fixed-output derivation produced path '/nix/store/8z8njf3i1jydzjq1zlc0v3qb7813jm2f-source' with sha256 hash '0kqglih3rv12nmkzxvalhfaaafk4b2irvv9x5xmc48i1ns71y23l' instead of the expected hash '0bwd5dy3crn08dijn06dr3mdsww98kqxfp8v5mvrdws5glvcxdsg'
cannot build derivation '/nix/store/dj3lpyqdjd432823wfzpp5ps8m8vkp88-servant-sphinx-documentation-0.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/l10yggix3irvz371vc0h3sbnf2l5fjcd-servant-0.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fax8wkbv8fzvrlhagbwxh4lrmjs2h5wh-cachix-0.1.1.drv': 1 dependencies couldn't be built
[0 built (1 failed)]
error: build of '/nix/store/fax8wkbv8fzvrlhagbwxh4lrmjs2h5wh-cachix-0.1.1.drv' failed
```
###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/44948
base-commit: a05e006675bc818336b8df4f68d3b5ab7be628fa
