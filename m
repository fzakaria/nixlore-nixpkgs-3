From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] WIP lib: Better extensible attrsets
Date: Thu, 29 Nov 2018 06:14:16 +0000
Message-ID: <51213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51213
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a WIP implementation of something like @edolstra's `{{...}}` recursive attrsets (from older https://gist.github.com/edolstra/29ce9d8ea399b703a7023073b0dbc00d), but with the `self`-`super` pattern. I'm all for the more ambitious goals (sharing abstractions for nixos/nixpkgs, no `callPackage`, prioritizes or something finer-grained over `super` sledge-hammer, etc), but fear without incremental steps like this, they won't happen.

  - Like it or not, `self` `super` is today's semantics for Nixpkgs
  - Doesn't try to fight `callPackage`, works very well with `self.callPackage` in the manner of Haskell package sets.
  - Recursion on merge solves the problem of deep overrides in overlays / recursive package sets

In particular, having both the inner and outer fixed points solves the problems with https://github.com/NixOS/nixpkgs/pull/44196 and my `injectOverride` alternative:
   - "Copying" (rebinding) an inner extensible attribute set just works, future overrides of the original won't affect the copy
  - overriding inside works per recursive merge
  - no `overrideScope` needed as one can just use `makeScope` to bind a local `callPackage` which will be updated automatically by extensible attrset merge.

The last commit is an example rushed example of how it simplifies `llvmPackages_5` and `darwin` inner attribute set overriding in the Darwin bootstrapping. Further simplification would come from the unrelated change of having just `llvmPackages_*.{tools,libraries}`, rather than that + the legacy smushing of everything inside those alongside.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

CC @ElvishJerricco

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51213
base-commit: 8d88e4f6c7b09fe811d92b346e5eafefe07a47c9
