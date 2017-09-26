From: "mboes" <mboes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Reinstate GHC v8.0.1
Date: Tue, 26 Sep 2017 00:27:21 +0000
Message-ID: <29791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29791
X-GitHub-Login: mboes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

GHC 8.0.1 was part of Nixpkgs, but now it's gone, breaking all LTS-7 builds and likely some other LTS series as well. This version was removed in 398b36431d6f08b4b9902a8e2d2d4eb0bd34e435 by @peti 

I submit that GHC 8.0.1 should stay for eternity, so that we can continue to build old LTS releases. Furthermore, GHC 8.0.2 has introduced unfortunate regressions. In particular, 8.0.2 does not support creating PIE executables at all. See https://ghc.haskell.org/trac/ghc/ticket/12759. Lack of PIE means that sparkle is unusable in such a release.

### Steps to reproduce

```
$ nix-shell -p haskell.compiler.ghc801
error: attribute ‘ghc801’ missing, at (string):1:66
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29791
