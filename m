From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Add Z3 dependency for Cryptol REPL users
Date: Sat, 10 Sep 2016 18:38:43 +0000
Message-ID: <18490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18490
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

[Cryptol](http://www.cryptol.net/) has a [dependency on Z3](http://www.cryptol.net/downloads.html), but its Nix derivation does not express this dependency.
I have worked around this locally with an override and `wrapProgram` (or alternatively `nix-env -iA z3` works), but I would like to upstream this change. It looks like `haskell-packages.nix` is auto-generated - what is the best way to add this dependency to `nixpkgs`?

cc @peti
### Steps to reproduce
``` console
$ nix-env -iA cryptol
$ cryptol
```
cryptol will exit with this error:
```
Errors encountered on startup; exiting:
    [error] z3 is required to run Cryptol, but was not found in the system path. See the Cryptol README for more on how to install z3.
```
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...): 17.03pre91001.f4c2339 (Gorilla)
- Nix version: (run `nix-env --version`): nix-env (Nix) 1.11.4
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`): "17.03pre91001.f4c2339"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18490
