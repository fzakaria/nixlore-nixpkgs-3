From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix test evaluation in restrict-eval
Date: Wed, 14 Nov 2018 05:31:18 +0000
Message-ID: <50342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50342
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will be more easily reviewed commit-by-commit.

For the `revCount` reset, I'm not 100% sure of myself, but with `shortRev` being a placeholder and the previous value being `56789` I'm ~99% sure it was supposed to be a placeholder too.

I have checked that the `--option restrict-eval true` reproducers now appear to build correctly locally.

Commit messages for easier reading:

#### release: reset `revCount` to a dummy placeholder

Placeholder had been removed in 7e968a4.

Additionally, bumps the `revCount` from `release-small.nix` and
`release-combined.nix` so that it's more obvious it's a placeholder.

CC: @vcunat

####  release: do not cleanSource when evaluating in restrict-eval

The current behavior, breaking restrict-eval=true, had been introduced
in 209f8b1. See also [1].

This change uses a hack to identify whether we're evaluating in
restrict-eval, keeping the optimization when not and reverting to the
old behavior when evaluating in restrict-eval.

This should fix the issues that appeared at [2] and [3], that followed
the change making us actually use this `nixpkgs` argument for tests
since 83b27f6 [4].

CC: @roberth

[1] https://github.com/NixOS/nixpkgs/commit/209f8b1acd4c#commitcomment-28419462

[2] https://github.com/NixOS/nixpkgs/pull/50233#issuecomment-438512807

[3] #50186

[4] #50233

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
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50342
base-commit: 4b5ffcb964b48c2754aa8964699b339840f507d3
