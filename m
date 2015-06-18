From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC is too big
Date: Thu, 18 Jun 2015 16:35:04 +0000
Message-ID: <8390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8390
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The GHC package is enormous:

```
# du -sch /nix/store/w81ga836igs6ww8xvm5bckwql0178ma5-ghc-7.10.1/ 
913M    total
```

While this is probably unpleasant for users (and packages that depend on GHC), it also puts significant strain on Hydra: copying nearly a GB of data to each build machine, for every version of GHC, takes a lot of time. Not to mention the time/cost of uploading those copies to the binary cache.

Maybe this could be reduced somehow? For example, the path above contains 626 MB of `*.a` files, in profiling and non-profiling versions, which are in addition to the shared library versions.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8390
