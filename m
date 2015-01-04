From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packages can't be built with GHC > 7.8
Date: Sun, 04 Jan 2015 01:49:39 +0000
Message-ID: <5568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5568
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Filing an issue to be more accessible.

Using GHC > 7.8 to build packages results in:

```
haddock: internal error: ./package.cache: openBinaryFile: does not exist
```

This is because lots has changed, even in 7.10-RC1:

https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg13895.html

@peti has already solved this problem with haskell-ng branch:

https://github.com/peti/nixpkgs/tree/haskell-ng

It seems like it needs some more work before it's ready to merge, though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5568
