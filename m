From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib/types: prioritise coercedType in coercedTo
Date: Tue, 14 Jan 2020 17:35:02 +0000
Message-ID: <77691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77691
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This more intuitively matches `types.either` and allows paths to be coerced to submodules again.

###### Motivation for this change

#76861's changes allowed strings to typecheck as submodules when they appear to be a path (start with a slash). A somewhat common use of `coercedTo` is to turn single values into an attrset/submodule: `with types; coercedTo str (value: { inherit value; }) valueSubmodule`. `coercedTo` currently will prioritise the final type if possible, and now that submodules can be set from paths this causes havoc when the module system tries to import what was previously meant to be just a config value.

A similar issue occurs with `types.either`, and #76861 suggests changing the order of the types as a solution. That approach isn't possible here and `coercedTo` feels backward in comparison, so this change reverses its behaviour.

cc @Infinisil who made the original submodule change and suggested this patch

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/77691
base-commit: 4490cfad6cda276fa753e66bff8183cfc15d9e07
