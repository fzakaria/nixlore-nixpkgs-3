From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] haskell generic-builder: Fix Dependencies
Date: Wed, 03 Jan 2018 06:19:54 +0000
Message-ID: <33368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33368
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The idea is that one can do `cabal configure $NIX_CABAL_FOREIGN_FLAGS` which ensure that Cabal knows about C headers and libs, but not the c compiler itself.

 - nativeGhc          -> depsBuildBuild
 - Setup.hs libraries -> nativeBuildInputs
 - other tools        -> nativeBuildInputs
 - libraries          -> (propagated)NativeBuildInputs

Also, I'm trying to start the process of smoothing over the differences between our builder and shell env.

 - Everyone gets tools
 - Everyone only accesses C through Cabal
 - No one gets extra `-system` or `-L` flags

I'd like to go even farther and
 1. stop using `ghcWithPackages`
 2. pass `--with-package-db` to `./Setup` / `NIX_CABAL_FOREIGN_FLAGS`
 3. Only use the new db in the builder for the to-be-built package

`ghcWithPackages`, OTOH, should use a `cc-with-packages`, for a completely (cabal-install or stack)-free persistent environments. Granted, I don't know why one would want to not use either of these tools, but if `ghcWithPackages` continues to exist with the plan above, this gives it its own clear-cut and distinct niche.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/33368
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
