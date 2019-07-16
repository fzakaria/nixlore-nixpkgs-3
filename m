From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] haskellPackages.glpk-hs: fix for ghc-8.6
Date: Tue, 16 Jul 2019 11:18:48 +0000
Message-ID: <64895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64895
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
From what I was able to understand, the hackage version of __glpk-hs__ does not work with the new __gasp__. Moreover, due to deprecated calls __glpk-hs__ doesn't compile with __ghc-8.6__, which is fixed by the patch.

The last [upstream](https://github.com/jyp/glpk-hs) change was 8 months ago.

###### Things done

Compiles fine with __ghc-8.4.4__, __ghc-8.6.5__, __ghc-8.8.1__.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64895
base-commit: e2cdec2e45034c50a6d7712df8d39971d503574f
