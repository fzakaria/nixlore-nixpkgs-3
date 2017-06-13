From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "haskellPackages.extend" and "haskellPackages.override" are incompatible
Date: Tue, 13 Jun 2017 20:15:45 +0000
Message-ID: <26561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26561
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `extend` to change stuff like the package set, it will remove `override`, preventing you from doing things like overriding the GHC used, or the `all-cabal-hashes`. Even if it didn't remove `override`, I'm guessing the `override` function installed by `nixpkgs.callPackage` would operate on the pre-`extend` object, thus eliminating any extensions added that way.

Fundamentally, I think `nixpkgs.callPackage` just needs to install an `extend` function itself, rather than having `haskellPackages` make its own. It needs to use the `self: super:` style so that you can extend the package with overrides arbitrarily many times. If it had this, the `overrides` argument to [`haskell-modules/default.nix`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/default.nix) wouldn't be necessary, since it would essentially be a strictly worse version of `extend`.
```bash
$ nix-repl "<nixpkgs>"
nix-repl> ((haskellPackages.extend (self: super: {})).override {}).ghc
error: attribute ‘override’ missing, at (string):1:2
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26561
