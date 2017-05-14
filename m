From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cabal2nix: assumes index is in ~/.cabal
Date: Sun, 14 May 2017 13:09:35 +0000
Message-ID: <25777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25777
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Trying to run `cabal2nix` results in 

```
cabal2nix: /home/nagisa/.cabal/packages/hackage.haskell.org/00-index.tar: openBinaryFile: does not exist (No such file or directory)
```

The file is instead in a different location configured by cabal configuration file.

### Steps to reproduce

```
cabal2nix --sha256=0 --shell cabal://SOMETHING
```

with index in a non-standard location.

## Technical details

* System: 17.09pre107265.0afb6d789c (Hummingbird)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25777
