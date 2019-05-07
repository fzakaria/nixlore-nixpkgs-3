From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell: add a callStack2nix function
Date: Tue, 07 May 2019 02:20:51 +0000
Message-ID: <61067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61067
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`callStack2nix` is a function similar to `callCabal2nix`, but instead of just creating a .nix file for a single Haskell package, it creates a whole overlay based on an Stackage LTS resolver.

This makes it very easy to build a Stack-based Haskell project with Nix.

`callStack2nix` uses the `stack2nix` tool to produce a `.nix` file as output.  You can see an example of what one of these files look like in the `stack2nix` repo:

https://raw.githubusercontent.com/input-output-hk/stack2nix/1143ceb8b395478d4e5bc8d2b0b0dee19e2f140a/stack2nix.nix

There is another function, `callStack2nixPkgSet`, that actually does the import-from-derivation so that the package set produced from `callStack2nix` is usable.

There is an example in the documentation, but here is a another example:
```nix
let
  src = fetchFromGitHub {
    owner = "chrisdone";
    repo = "intero";
    rev = "8da81244783fbf03afb49660423c875f2e874fba";
    sha256 = "17vibxapzp4wf0dfc56x98wsf3wy98ghj5h10nyf7xcfwy6k0rja";
  };

  interoPkgSet = haskellPackages.callStack2nixPkgSet {
    name = "intero";
    inherit src;
    sha256 = "163mmyl1c718g3i5r7djr4x2m07id190zb3pjl69flh0wyxwzzzc";
    hackageSnapshotTimestamp = "2019-04-16T00:00:00Z";
    haskellPackagesCompiler = pkgs.haskell.packages.ghc822;
    doCheck = false;
    doHaddock = false;
  };

in

interoPkgSet.intero
```
This example demonstrates using `callStack2nixPkgSet` to easily build the [intero](https://github.com/chrisdone/intero) tool.

###### Motivation for this change

I wanted an easy way to build a stack-based Haskell project with nix.

Every once in a while it comes up on the issue tracker or IRC that someone wants an easy way to build a Stack-based Haskell project with nix, and there is currently no way to do this.  I think it would be nice to have a short-and-sweet method for doing this in nixpkgs.

There are a few alternatives (like using `stack2nix` by hand to generate a package set, using `haskell.nix`, etc), but they all require more work and additional understanding to use.

Pinging @peti. I opened this as a PR against `master`, because it doesn't really affect any of the other Haskell stuff, but I can always rebase it against the `haskell-updates` branch if this is easier.

###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61067
base-commit: 6ad3c59f03cfd9e635f8b6466879673a19607fdb
