From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: delay/remove 4 deprecation warnings
Date: Tue, 29 Oct 2019 16:34:03 +0000
Message-ID: <72260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72260
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue was seen when, for example, I've tried to nix-shell into docs:
```
$ nix-shell nixpkgs/doc
trace: `mkStrict' is obsolete; use `mkOverride 0' instead.
trace: `lib.nixpkgsVersion` is deprecated, use `lib.version` instead!
trace: Warning: `showVal` is deprecated and will be removed in the next release, please use `traceSeqN`
trace: lib.zip is deprecated, use lib.zipAttrsWith instead

nix-shell $
```
IMO it is clutter, so I did a few adjustments:

1. For multi-arity functions I've moved deprecation warning deeper, so
    shallow function evaluation doesn't trigger warning message, only deep evaluation does that.
2. Move function to `lib/deprecated.nix`.
   a) for 0-arity functions (lib.nixpkgsVersion) I've also removed deprecation
      message, as there is no way to silence it other way.

The worst thing is deprecation message removed for `lib.nixpkgsVersion`, but
I hope future linters will be able to scan `lib/deprecated.nix` and report deprecated
stuff before evaluation.

###### Motivation for this change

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
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @

---
GitHub: https://github.com/NixOS/nixpkgs/pull/72260
base-commit: 9d3687ff1598024f03b39ab692973d8359f229cd
