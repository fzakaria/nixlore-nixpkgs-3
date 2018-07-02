From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] Idris packages clean ups and updates
Date: Mon, 02 Jul 2018 04:49:07 +0000
Message-ID: <42861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42861
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
1. Installs Idris package documentation
2. Have `prelude` and `base` as default dependencies, have `idris` as a `buildInput`, propagate Idris' `meta.platforms` to all packages
3. Clean up Idris packages via 2.
4. Mark some packages as broken
5. Fix some packages that were broken (mainly due to Idris 1.3 not allowing upper case identifiers)
6. Fix some builds via my own forks

I recommend reviewing by commit, they represent above points in order. Edit: Right now it seems that GitHub somehow messed up the order.. it's correct directly viewed on [my branch](https://github.com/Infinisil/nixpkgs/commits/fix/idris-forks)

For 6., these are the upstream PRs:
- [ ] https://github.com/danilkolikov/categories/pull/5
- [ ] https://github.com/david-christiansen/derive-all-the-instances/pull/9
- [x] https://github.com/Heather/Control.Eternal.Idris/pull/1
- [x] https://github.com/clayrat/idris-semidirect/pull/1 or <s>https://github.com/clayrat/idris-semidirect/pull/2</s>

This PR should **not be merged for 1 week** (That's what the WIP indicates), to give the above PR's time to be merged, at which point I'll replace my fork with the master version. I propose to use my fork if it takes longer than that.

Ping @brainrape @shlevy @ttuegel

###### Things done

All `idrisPackages` that aren't broken (or have a broken dependency) now build successfully.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/42861
base-commit: a04c9e2deb41d8cadcf7789505902d76c2933581
