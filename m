From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/7] ghc: Add `enableDwarf` flag, off by default.
Date: Sat, 15 Dec 2018 18:27:51 +0000
Message-ID: <52255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52255
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows our GHCs to build programs with DWARF debug information when `-g` is passed, see https://ghc.haskell.org/trac/ghc/wiki/DWARF.

~On by default on non-Darwin only because `elfutils` (which GHC uses for this) works only for ELF executables.~ Off by default until [GHC ticket #15960 - Using -g causes differences in generated core](https://ghc.haskell.org/trac/ghc/ticket/15960) is fixed.

PR is against `staging` so that the impact can be properly evaluated.

###### Motivation for this change

This can make debugging of many Haskell bugs and performance issues significantly easier.

Common use cases are:

* load the core dumps in gdb and see from what Haskell segfaulting C code is called
* set breakpoints and use valgrind to debug malloc issues
* you can also use `perf` and `kcachegrind` to debug performance issues but results here are mixed

~This change is expected to increase the size of GHC and Haskell libraries, as debugging symbols are added to the object files.

The size of the eventual Haskell binaries that are not explicitly built with `ghc -g` should remain unaffected when the standard statish linking is used (that links Haskell libraries statically, and system libraries dynamically, which is nixpkgs' default).

Closure size should rise minimally to the addition of `elfutils` that provides `libdw`.

I believe that the slightly increased download size for developers will be tremendously offset by the benefits of being able to trouble-shoot crashes and performance issues without having to recompile the entire ecosystem.
(This is from my own perspective of using Haskell for work every day for many years, but I'm relatively sure that others feel the same.)

CC @bgamari @angerman @Gabriel439 @vaibhavsagar @basvandijk @roelvandijk 

###### Things done

Much of the below isn't ticked yet because building takes a while and I added it for all GHC versions.

I have tested the change on 8.2.2 on top of `release-18.03` so far, where I managed to produce dwarf symbols.

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Assured whether relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

## TODO list

* [ ] Leave some time to collect info on who's onboard with this change
* [x] Fix [forgotten `GhcLibHcOpts = -g3` and `GhcRtsHcOpts = -g3` entries](https://github.com/bgamari/ghc-utils/blob/9f5a7dc633e567f193027685174736c83ed2520a/rel-eng/bin-release.sh#L182-L188) (same as, from https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447597748)
  * [x] Fix [build error](https://github.com/NixOS/nixpkgs/pull/52255#issuecomment-447610795)
* [x] Figure out how to make it built by Hydra even though it's off by default for now
  * @basvandijk showed me how to do it, adding an attribute set [here](https://github.com/NixOS/nixpkgs/blob/47a4d99c4feae07ca5c9cbaa4888e4081c20cdbb/pkgs/top-level/haskell-packages.nix#L123) which will automatically be built on Hydra by [`release.nix`](https://github.com/NixOS/nixpkgs/blob/47a4d99c4feae07ca5c9cbaa4888e4081c20cdbb/pkgs/top-level/release.nix#L180) (see e.g. how the `integer-simple` one is built [here](https://hydra.nixos.org/job/nixpkgs/trunk/haskell.compiler.integer-simple.ghc822.x86_64-linux)/[here](https://hydra.nixos.org/build/85586694))
* [ ] Do some testing if everything works as expected

---
GitHub: https://github.com/NixOS/nixpkgs/pull/52255
base-commit: 2d381653e280c9b4907620b7dfa5e036edd143b7
