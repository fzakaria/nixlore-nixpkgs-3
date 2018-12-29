From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] WIP: Declarative wrappers
Date: Sat, 29 Dec 2018 15:56:15 +0000
Message-ID: <53046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53046
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds library functions and a setup hook for creating wrappers declaratively.

###### Motivation for this change

To do:
- [ ] Solve multiple outputs. Where does `libexec` go? Do we want to support executables at arbitrary locations and outputs? Hardcode `lib.getOutput "bin"` or introduce an extra level of nesting so we can specify the output? `"wrappers."bin"."bin/foo".PATH.value = [ git ];`
- [ ] Find right location for "lib" code.
- [ ] Consider the default values.
- [ ] Documentation
- [ ] Changelog
- [ ] Use it in several separate commits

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/53046
base-commit: 6b1a429df33617bb99797bfbe00e13e5bce1e9ad
