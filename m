From: "CRogers" <CRogers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Minimal GHC 7.8.2 nix expression fails on OS X (hscolour has problems)
Date: Sun, 29 Jun 2014 14:59:57 +0000
Message-ID: <3129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3129
X-GitHub-Login: CRogers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The minimal GHC 7.8.2 nix expression:
```
{ pkgs ? (import <nixpkgs> {})
, haskellPackages ? pkgs.haskellPackages_ghc782
}:

haskellPackages.cabal.mkDerivation (self: {
  pname = "test";
  version = "0.1.0.0";
  src = ./.;
  isLibrary = false;
  isExecutable = true;
})
```
Fails with this output: http://pastebin.com/htBqFH3L when running `nix-shell --pure`. A repo with file in is at https://github.com/CRogers/nixtest.

After discussing this on the irc channel, this can be fixed by adding `hyperlinkSource = false` in the expression.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/3129
