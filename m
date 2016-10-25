From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: Remove lib directory if no active libraries
Date: Tue, 25 Oct 2016 05:53:42 +0000
Message-ID: <19848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19848
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I want to compile statically linked Haskell binaries with small closures so that I can put them into Docker images.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

Currently we can't compile static executables if the .cabal file
contains a section for both executables and libraries.

This is because we do a "./Setup install" which copies the libraries,
even when "isLibrary = false' is specified. It doesn't seem like Cabal
provides a way to specify installing only libraries - so this just
removes the default directory which Cabal installs into.

This expression shows the problem:

  haskell.lib.overrideCabal haskellPackages.palindromes (p: {
    isLibrary = false;
    enableSharedExecutables = false;
  })

The above will have references to GHC in its closure because the lib
directory had references to GHC.

After this change, the closure should only contain base things like GMP
and glibc.

---

@peti @shajra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19848
base-commit: 6dc6147d8f3257935ebfc71aa1faf6b3b305de53
