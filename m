From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Haskell generic-builder: clean before configuring.
Date: Mon, 01 Aug 2016 22:21:20 +0000
Message-ID: <17439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17439
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is particularly useful when the `src` of the Haskell package is a local
directory for a project you are working on, in which there probably is a dirty
`dist` directory created by `Setup.hs` or `Cabal`. By calling `./Setup.hs clean`
before `configure`, we ensure that this directory is cleaned up and that `Cabal`
and `ghc` don't try to pick any build objects from this directory. Calling
`clean` always succeeds, even in projects when there is nothing to clean.
###### Things done
- [x] Tested using sandboxing
  ([nix.useChroot](http://nixos.org/nixos/manual/options.html#opt-nix.useChroot) on NixOS,
    or option `build-use-chroot` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [x] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17439
base-commit: 26a2392594ad432883f9af06951e7b4c5e108eac
