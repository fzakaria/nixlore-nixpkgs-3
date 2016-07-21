From: "kalhauge" <kalhauge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] haskell-ghc: fix darwin issue
Date: Thu, 21 Jul 2016 10:02:32 +0000
Message-ID: <17145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17145
X-GitHub-Login: kalhauge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Cabal does not adequately add include-libs to the DYLD_LIBRARY_PATH environment, which is needed by some of the internals, when using external libraries. This pull-request is a fix to #16357, which now works. 

Downside: This change require recompilations of all libraries, so I have tired to write the change so that it only affects Darwin users. 

Also, ideally this should be fixed from Cabal's side but until then this will keep the wheels spinning.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [x] OS X
  - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
  Z3 now loads from ghci.

```
nix-shell -p "(import ./. {}).haskell.packages.ghc7102.ghcWithPackages (p: [ p.z3 ])"
[nix-shell:~/nixpkgs]$ ghci
GHCi, version 7.10.2: http://www.haskell.org/ghc/  :? for help
Prelude> import Z3.Monad
Prelude Z3.Monad>
```
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17145
base-commit: a78ecb0d3318d247dd27ae41cd4bd8a904fd61c8
