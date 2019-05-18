From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Elm: fix "Map.! when compiling with --debug"
Date: Sat, 18 May 2019 16:27:03 +0000
Message-ID: <61680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61680
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The elm compiler has a long standing bug that may prevent compiling in debugging mode. The extremely slow pace of release means that this bug is open since months and will be open for many more. While it seems like there will be a 0.19.1, we have no idea on the timeframe, so we apply a proposed patch in the meantime.
This patch is a fix for [#1851](https://github.com/elm/compiler/issues/1851).

###### Things done
- [X] Regenerated `versions.dat` using [`update.sh`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/elm/update.sh)
- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [X] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [X] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Assured whether relevant documentation is up to date
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/61680
base-commit: 8932e2c30a97ed78e253dd552ac4a78bcdc5b919
