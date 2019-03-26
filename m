From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] ghc.withPackages: can add user arguments to wrapper
Date: Tue, 26 Mar 2019 08:46:48 +0000
Message-ID: <58341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58341
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I am trying to debug a haskell library used by my program. Everytime I change this library, I need to relaunch the nix-shell of my haskell program to get an up to date ghc environment.
My idea is to wrap the GHC with an `-i/local/lib/we/debug`. Because the library I debug is also in NIX_GHC_LIBDIR, I wonder if I can prefix NIX_GHC_LIBDIR so that ghc picks the debug version over the one in the environment.
If there is a better way let me know.

One difficulty is I am not sure how to pass `postBuild`, `makeWrapper` args to withPackages, the feature seem unused ?

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/58341
base-commit: c10bc73988d520b8a6c3051a58583f2d73c95e99
