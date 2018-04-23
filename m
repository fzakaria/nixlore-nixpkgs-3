From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-pin: 0.1.2 -> 0.2.2 and add updateScript
Date: Mon, 23 Apr 2018 05:43:52 +0000
Message-ID: <39355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39355
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Reattempting https://github.com/NixOS/nixpkgs/pull/39323 (/cc @Mic92). I've squashed the commits together into one for easy reverting if hydra chokes on it again, but I don't think it'll be necessary since I've moved the import-from-derivation behind a function.

With this branch:
```
$ env NIX_PATH=nixpkgs=$HOME/dev/nix/nixpkgs/ nix-instantiate maintainers/scripts/find-tarballs.nix --eval --strict --arg expr '(import <nixpkgs> {}).nix-pin' --show-trace --restrict-eval
# ( lots of tarballs )
```
On the previous PR, the above command failed with the same error as hydra (https://hydra.nixos.org/build/73131644/nixlog/1)

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [x] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [x] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39355
base-commit: 23ccc6904a5cd6f958a35e0e547bd65ed086f2bb
