From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?nix-build_fails_when_"src"_contains_Unicode_characters,_i.e._"s?= =?utf-8?q?rc_=3D_/tmp/cr=C3=A9at=C3=BAr"?=
Date: Mon, 01 Jun 2015 20:47:59 +0000
Message-ID: <8123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8123
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a couple of accented characters in my .cabal file (but only in the `description`, `copyright` and `author` fields). This file works fine when I build it on a non-NixOS system with sandboxes, but on a NixOS system, the nix-build step causes an error:

```
error: invalid character ‘�’ in name ‘créatúr’
(use ‘--show-trace’ to show detailed location information)
```

And if I do `nix-build --show-trace`, I get:

```
error: while evaluating the attribute ‘src’ of the derivation ‘haskell-creatur-5.9.6’ at "/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/development/haskell-modules/generic-builder.nix":123:3:
invalid character ‘�’ in name ‘créatúr’
```

I think this is a bug. Although the call to `nix-build` is what triggers the error, if I understand correctly, `nix-build` doesn't know anything about cabal files, so I suspect the problem occurs elsewhere. 

The files `creatur.cabal`, `shell.nix`, `project.nix`, and `default.nix` are here: https://gist.github.com/mhwombat/716cd1cc181bac64991b'

My workflow:
1. I created default.nix.
2. `cabal2nix ./. --shell > shell.nix`
3. `cabal2nix ./. > project.nix`
4. `nix-shell`
5. `nix-build` (which produces the error)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8123
