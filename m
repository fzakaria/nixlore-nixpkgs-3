From: "pjan" <pjan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Adds modifier option to developPackage
Date: Tue, 30 Jan 2018 03:34:49 +0000
Message-ID: <34405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34405
X-GitHub-Login: pjan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
`developPackage` uses the default haskell package settings. While the option to set `(source-)overrides` allows the modification of packages the derivation depends on (e.g. `dontHaddock`, `doBenchmark`, ...), these settings can't be updated for the package itself. Adding the option to pass a `modifier` unlocks this option.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34405
base-commit: 499b3edb306988d9ec91db50174aa85a896e585b
