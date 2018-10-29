From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/lib/eval-config.nix: toString modulesPath
Date: Mon, 29 Oct 2018 14:43:30 +0000
Message-ID: <49401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49401
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


###### Motivation for this change

Referencing `modulesPath` in NixOS configurations can cause evaluation errors in restricted mode.
If used as `${modulesPath}` (as in all use-sites in `nixpkgs`) the modules subtree is copied into its own store path. Access to this path will be forbidden in restricted mode.

Converting to a string solves this issue. `${builtins.toString modulesPath}` will point to a subdirectory of the nixpkgs tree out of which `evalModules` is called.

This change converts `modulesPath` to a string by default so that the call-site doesn't have to anymore.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
    None of the tests seems to use `modulesPath` directly. But, I picked `nixos/tests/nsd.nix` at random and it still passes.
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49401
base-commit: 79c7ccd351c2cd7f54e16525b4468cbec24909c5
