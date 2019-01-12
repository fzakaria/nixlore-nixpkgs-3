From: "evhan" <evhan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ugarit: fix build by using chicken-4.x
Date: Sat, 12 Jan 2019 21:10:06 +0000
Message-ID: <53854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53854
X-GitHub-Login: evhan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugarit only works with CHICKEN 4, not CHICKEN 5 (which is the version in nixpkgs since 69ef070296e), so use the egg tools from chicken-4 for ugarit and ugarit-manifest-maker.

###### Motivation for this change

The `ugarit` and `ugarit-manifest-maker` packages are broken since they're building with the wrong version of the CHICKEN compiler and libraries.

###### Things done

Pass the CHICKEN 4 versions of `eggDerivation` and `fetchegg` to those two packages explicitly so that they build and install with the right compiler/runtime/dependency sources.

Store size check isn't really applicable since the build was broken before, but here's the after:
```
/nix/store/v35vaww3312p6i5zgrdmn77hx2xaspsi-chicken-ugarit-2.0    243735720
/nix/store/hh96kdqy99w80j1x0vq62vd8glbkmgi8-chicken-ugarit-manifest-maker-0.1     241374104
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53854
base-commit: 36587a587ab191eddd868179d63c82cdd5dee21b
