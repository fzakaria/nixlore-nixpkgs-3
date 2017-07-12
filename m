From: "dmjio" <dmjio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] miso: init at 0.2.0.0
Date: Wed, 12 Jul 2017 07:13:59 +0000
Message-ID: <27322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27322
X-GitHub-Login: dmjio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds `miso-0.2.0.0` to `ghcjs` overrides
cc @peti 

###### Motivation for this change
To add the correct dependencies to the ghcjs version of [miso](https://github.com/dmjio/miso).

Currently, the version of `miso` in `hackage-packages.nix` is for `ghc` only (i.e. doesn't have correct `ghcjs` depedencies -- since it wasn't generated with `cabal2nix` appropriately. It needs to specify the correct compiler flag, `cabal2nix --compiler ghcjs`, otherwise it will not build). This override specifies a new derivation with the correct client dependencies when using `haskell.packages.ghcjs.miso` (basically same as calling `cabal2nix --compiler ghcjs`)

###### Things done

- [x] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [x] Linux
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27322
base-commit: 6620e007f48a526544d59b949eae8143a66cb597
