From: "YPares" <YPares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: generic-stack-builder was missing an env var
Date: Wed, 15 Jun 2016 15:19:24 +0000
Message-ID: <16250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16250
X-GitHub-Login: YPares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The haskell.lib.buildStackProject function (provided by `haskell-modules/generic-stack-builder`)
was not setting STACK_PLATFORM_VARIANT="nix".
This is an issue (as exposed in https://github.com/commercialhaskell/stack/issues/2258) because stack sandboxes packages, those built with its own GHC are separated from those built with GHC from Nixpkgs.
This env var is how stack distinguishes the sandboxes.
###### Things done
- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
  - [ ] NixOS
  - [ ] OS X
  - [x] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/16250
base-commit: 285aee3c1212a9b47d20644f846d0be6e3f16163
