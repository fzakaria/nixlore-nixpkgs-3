From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Malformed symbol table linking libiconv-osx
Date: Mon, 09 May 2016 21:26:59 +0000
Message-ID: <15335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15335
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The following error occurs when certain tools try to link to the "libiconv-osx" derivation.

```
ld: malformed mach-o, symbol table not in __LINKEDIT file '/nix/store/fpvaajf5kbwwnrlzs839hbf0x224ha2k-libiconv-osx-10.9.5/lib/libiconv.dylib' for architecture x86_64
```

It looks like the offending part is [pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix line 10-13](https://github.com/NixOS/nixpkgs/blob/b10659196b14358858c786749824956fac3a889d/pkgs/os-specific/darwin/apple-source-releases/libiconv/default.nix#L10). Pinging @copumpkin to see whether the reexport_library part is still necessary because it looks like the XCode 7.3 update broke it somehow.
### Steps to reproduce

Install ghc and cabal-install.

Run "cabal install old-time". (only occurs on Darwin)

See [issue in stack](https://github.com/commercialhaskell/stack/issues/2044).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15335
