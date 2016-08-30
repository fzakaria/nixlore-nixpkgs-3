From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell: "unable to decommit memory: Invalid argument"
Date: Tue, 30 Aug 2016 10:09:39 +0000
Message-ID: <18118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18118
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Post `staging` merge, lots of Haskell programs print the following errors:

```
ghc-pkg: unable to decommit memory: Invalid argument
cabal: unable to decommit memory: Invalid argument
```

Incidentally, it seemed that some Haskell builds were running out of memory (None left on Hydra as I restarted all of the them).

There's a GHC issue mentioning this problem along with a suggested patch: https://ghc.haskell.org/trac/ghc/ticket/12495

@peti, should we apply?
### Steps to reproduce

http://hydra.nixos.org/build/39371982/log/raw

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18118
