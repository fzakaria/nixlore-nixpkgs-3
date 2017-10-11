From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] texlive: 2016 -> 2017
Date: Wed, 11 Oct 2017 22:42:27 +0000
Message-ID: <30332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30332
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fix #27086

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [x] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
~~Not much testing was done on this.~~ ~~```scheme-small``` is not working, but ```scheme-full``` should work.~~

cc @vcunat

TODO

- [x] Fix crash during evaluation of ```scheme-full``` on Linux with nix 1.11.x
- [x] Find way to freeze packages or mirror like was done before

EXTRA

- snapshot of pkgs.nix with the original hashes: https://gist.github.com/veprbl/3dc563802c97a95bcdc4eac6650ede7d

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30332
base-commit: dc309e98afc58671d60ec28b9546cc5cc0d085ce
