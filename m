From: "Aver1y" <Aver1y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/23] haskell: Fix developPackage ignoring extend
Date: Mon, 25 May 2020 00:26:56 +0000
Message-ID: <88841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88841
X-GitHub-Login: Aver1y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Previously `developPackage` would ignore `extend`, because `extensible-self`
would still refer to the unextended package set even after an `extend`,
i.e.:
```
(haskellPackages.extend f).developPackage = haskellPackages.developPackage
```
This fixes this by using `extends` on `self.__unfix__` instead of using
`extensible-self`. Since `extensible-self` wasn't otherwise used it was
removed.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88841
base-commit: 27b4d7a8956e5044624a1f53b4c1ea0efc42b646
