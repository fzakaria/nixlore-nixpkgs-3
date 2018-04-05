From: "enterprisey" <enterprisey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Type coercion error in make-package-set while building
Date: Thu, 05 Apr 2018 20:33:50 +0000
Message-ID: <38487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38487
X-GitHub-Login: enterprisey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I run `nix-build` after cloning [jwiegley/hoogle-local][0], I get the error "value is a function where a list was expected". The stack trace blames [this line][1], character 24, which is the symbol `packages`.

### Steps to reproduce
1. Clone [jwiegley/hoogle-local][0].
2. Cd into the new directory and run `nix-build`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-116-generic, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(daniel): `"nixpkgs-18.09pre134684.9049f8a418b"`
 - nixpkgs: `/home/daniel/.nix-defexpr/channels/nixpkgs`

[0]: https://github.com/jwiegley/hoogle-local
[1]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/make-package-set.nix#L200

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38487
