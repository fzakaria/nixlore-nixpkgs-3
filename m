From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] super-user-spark: update, switch to haskellPackages LTS 8.x GHC 8.0.2
Date: Wed, 22 Feb 2017 20:20:38 +0000
Message-ID: <23085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23085
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This updates super-user-spark to support the recent change in nixpkgs
of the haskellPackages to LTS 8.x using GHC 8.0.2 [[mailinglist]].

It also includes some changes to the super-user-spark package,
upgraded to commit ab86356 [[github]].

This could go to the [17.03] milestone.

The updated derivation is obtained by running [scripts/cabal2nix] from the upstream repository and tweaking the result.

[mailinglist]: https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg31818.html
[github]: https://github.com/NorfairKing/super-user-spark/tree/ab8635682d67842b9e6d909cf3c618014e4157f2
[scripts/cabal2nix]: https://github.com/NorfairKing/super-user-spark/blob/master/scripts/cabal2nix
[17.03]: https://github.com/NixOS/nixpkgs/milestone/10


###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/23085
base-commit: cb6d15549a58e1eb4b7607e95faaaaa2e020b553
