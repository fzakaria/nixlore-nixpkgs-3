From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] psc-package: Stop using haskellPackages to build
Date: Thu, 19 Mar 2020 21:42:23 +0000
Message-ID: <82964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82964
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The current `psc-package` doesn't compile anymore, both becasue it's not compatible with GHC 8.8 and because the version of `base-compat` in `haskellPackages` is newer than what it supports.

The new approach just downloads a prebuilt binary and patches the linker paths. This means we're using the official supported compiler so we match other installations of `psc-package`, at the downside of fewer supported platforms. This was the recommended approach from https://github.com/purescript/psc-package/issues/165.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS (with sandbox)
   - [X] macOS (without sandbox)
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [X] Ensured that relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

I tested one package that depends on this (`nodePackages.insect`). I don't anticipate any issues with dependent packages as this is the same version of `psc-package` as before, so it should behave the same.

CC @Profpatsch

---
GitHub: https://github.com/NixOS/nixpkgs/pull/82964
base-commit: d07af374c1bac77f2ede030fffcc445616038492
