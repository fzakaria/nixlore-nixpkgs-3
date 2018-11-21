From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] nixpkgs: Begin moving to buildSystem parameter, away from crossSystem
Date: Wed, 21 Nov 2018 10:18:35 +0000
Message-ID: <50875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50875
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In response to #36217, #49510, #49765.

###### Motivation for this change

The general issue seems to be that `localSystem` is the wrong abstraction.
It is documented in only [one section](https://nixos.org/nixpkgs/manual/index.html#sec-cross-usage) of the manual, about invoking nixpkgs for cross compilation and apologizing for the current situation. It does not seem to be useful outside the task of invoking nixpkgs. In this issue I (too) am proposing to use the existing *build* and *host* terminology, instead of maintaining separate terms *local* and *cross* for the singular purpose of invoking nixpkgs.

In a declarative system, we care more about the result than the
process, and the only useful property of the result is *hostSystem*.
Knowing hostSystem, the only other piece of information we need
in order to derive the previous attributes is *buildSystem*, which
is extrinsic to the *result* and can typically be forgotten.

This PR is work in progress. TODO:
 - [ ] Test more extensively
 - [ ] Decide what the impure defaults should be in `top-level/impure.nix`
     - Probably best to have `buildSystem ? null`. Cross-users will have specify `buildSystem` or we'll have to keep `crossSystem` around for the purpose of simultaneously setting `hostSystem` and `buildSystem = currentSystem`. Any opinions?
 - [ ] Implement the impure defaults, in a backwards compatible way
 - [ ] Add deprecation message to `localSystem` and possibly `crossSystem`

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
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50875
base-commit: 206a1c00baea8678dcce8c75dcc3df48ba59539b
