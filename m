From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: Add enableBootLibPIC option.
Date: Wed, 27 Sep 2017 02:00:32 +0000
Message-ID: <29829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29829
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This adds an option called `enableBootLibPIC` to the non-binary GHC derivations. This option simply builds the GHC boot libraries with `-fPIC`. Providing position-independent boot libraries allows one to easily build Haskell code into shared objects that are statically linked against all Haskell dependencies, including the RTS. This is not possible with the default GHC build. This is principally desirable when providing Haskell libraries that are meant to be called from foreign code, since the calling code's linking process doesn't have to know anything about GHC at all.

This may be a rather niche use case, although it would be nice to add GHCs with this option set true to the binary cache.

###### Things done

- [ pending ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ pending ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29829
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
