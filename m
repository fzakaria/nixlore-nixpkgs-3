From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/0] haskell: disable library profiling for static executables
Date: Mon, 20 Aug 2018 20:55:48 +0000
Message-ID: <45406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45406
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @ryantm I would like your review on this just in case I'm missing something.

###### Motivation for this change

Haskell packages overridden with `justStaticExecutables` (like `cabal-install`, `stack`, `pandoc`, `darcs`, etc.) don't provide libraries in the end result so it's futile to build them with library profiling enabled because it will just take extra time.

###### Things done

You can see that without this patch profiled libraries are build by default:
```
$ time nix-build -E 'let pkgs = import ./. {}; in pkgs.haskell.lib.triggerRebuild pkgs.hlint 1'
these derivations will be built:
  /nix/store/ffygpzmyrz8n9sprjn7k2bs67wbqm2hn-hlint-2.1.10.drv
...
[52 of 53] Compiling Language.Haskell.HLint3 ( src/Language/Haskell/HLint3.hs, dist/build/Language/Haskell/HLint3.o )
[53 of 53] Compiling Language.Haskell.HLint ( src/Language/Haskell/HLint.hs, dist/build/Language/Haskell/HLint.o )
[ 1 of 53] Compiling HSE.Type         ( src/HSE/Type.hs, dist/build/HSE/Type.p_o )
[ 2 of 53] Compiling HSE.Util         ( src/HSE/Util.hs, dist/build/HSE/Util.p_o )
...
0.57s user 0.05s system 1% cpu 41.737 total
```
With this patch they won't be build resulting in a faster build:
```
$ time nix-build -E 'let pkgs = import ./. {}; in pkgs.haskell.lib.triggerRebuild pkgs.hlint 2'
these derivations will be built:
  /nix/store/hxgp88ywqbkm6r64c1k3bad578rngc9i-hlint-2.1.10.drv
...
[52 of 53] Compiling Language.Haskell.HLint3 ( src/Language/Haskell/HLint3.hs, dist/build/Language/Haskell/HLint3.o )
[53 of 53] Compiling Language.Haskell.HLint ( src/Language/Haskell/HLint.hs, dist/build/Language/Haskell/HLint.o )
ignoring (possibly broken) abi-depends field for packages
Preprocessing executable 'hlint' for hlint-2.1.10..
Building executable 'hlint' for hlint-2.1.10..
...
0.54s user 0.07s system 2% cpu 29.988 total
```
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/45406
base-commit: bfd70a0033603c2aa080f2e3dc305605b4f23b96
