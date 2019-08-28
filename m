From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] haskell: get cabal-install 3.0.0.0 building on ghc-8.6.5 and ghc-8.8.1
Date: Wed, 28 Aug 2019 13:17:00 +0000
Message-ID: <67624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67624
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Taking a look at hdyra, it appears that `cabal-install` has recently been updated to 3.0.0.0, but it is failing to build on both GHC-8.6.5 and GHC-8.8.1:

- job: https://hydra.nixos.org/eval/1539239
- GHC-8.8.1: https://hydra.nixos.org/build/99351396
- GHC-8.6.5: https://hydra.nixos.org/build/99458404

This PR tries to fix cabal-install-3.0.0.0 so it builds on both GHC-8.6.5 and GHC-8.8.1.

Here's a summary of why cabal-install-3.0.0.0 doesn't work on both GHCs, and the changes I made in this PR:

- GHC-8.6.5:

    - cabal-install requires the [resolv](http://hackage.haskell.org/package/resolv) package.  However, the most recent version of `resolv` (0.1.1.3) requires base-4.13 (GHC-8.8.1).  So this PR makes sure a `resolve_0_1_1_2` is generated, and then uses that to build `cabal-install`.  (Although, I haven't actually generated `hackage-packages.nix`, so this code shouldn't work until `hackage-packages.nix` is regenerated).

- GHC-8.8.1:

    - cabal-install has an unnecessary dependency on `base <= 4.13`, so it has been jailbroken.

    - the `regex-base` package needs to be jailbroken (and patched) to work with `base-4.13` (GHC-8.8.1), however the build-depend is in a conditional, which it appears jailbreak-cabal can't deal with.  So I've had to do this by hand.

I also removed the `cabal-install-3` derivation, since it isn't needed anymore.

With these changes, I am now able to build `cabal-install`:
```console
$ nix-build -A haskell.packages.ghc865.cabal-install
/nix/store/91gdifa89jp99123kkklxakkyl234jxb-cabal-install-3.0.0.0
$ nix-build -A haskell.packages.ghc881.cabal-install
/nix/store/ggz9mffjm73kryx517xyja1xx6hakvv1-cabal-install-3.0.0.0
```
###### Things done

- [X] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

###### Notify maintainers

cc @peti @Infinisil

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67624
base-commit: 75388ff04f9ea724b0560fc710b07046a13f1a2d
