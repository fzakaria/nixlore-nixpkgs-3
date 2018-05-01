From: "Taneb" <Taneb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix in nixpkgs 18.03 is broken for packages with Unicode in .cabal file
Date: Tue, 01 May 2018 12:41:38 +0000
Message-ID: <39806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39806
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`nixpkgs` 18.03 includes `cabal2nix` version 2.9. This version has a bug which prevents using it with any package with non-ASCII characters in its .cabal file from a local directory and from a git URI. This includes `clash-prelude` and, alarmingly, `cabal2nix`.

`master` of `nixpkgs` includes `cabal2nix` version 2.9.2 which fixes this issue. Including this version of `cabal2nix` in 18.03 would solve this issue.

### Steps to reproduce

To demonstrate the issue with the `cabal2nix` in 18.03, I did the following steps:

```sh
cabal unpack cabal2nix-2.9
nix-build cabal2nix
result/bin.cabal2nix cabal2nix-2.9/
```

This prints:
```
*** parsing cabal file: user error (cannot parse "./cabal2nix-2.9/cabal2nix.cabal")
cabal2nix: nix-prefetch-zip: createProcess: runInteractiveProcess: exec: does not exist (No such file or directory)
```

## Technical details

I am using using Nix version 1.11.9 and `nixpkgs` revision 4647755b9fd44f37ce6361597c7ac4694d14a742

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39806
