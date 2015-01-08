From: "k0ral" <k0ral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use a newer transformers/mtl than the one bundled with GHC
Date: Thu, 08 Jan 2015 22:33:26 +0000
Message-ID: <5649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5649
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest GHC (7.8.4) is bundled with `transformers-0.3`, while `transformers-0.4` has been out for a while.
As a consequence, by default, all haskell packages are built with an old `transformers`, notably the binaries provided by hydra. It makes your life difficult when you want to build a package with a newer `transformers`/`mtl`, since all its dependencies will be built with the old one, resulting in a message like this (from cabal):

```
Warning: This package indirectly depends on multiple versions of the same
package. This is highly likely to cause a compile failure.
package my-package-x.y requires mtl-2.2.1
package a-dependency-of-my-package-x.y requires mtl-2.1.3.1
```

I suppose I should override the `ghcPrefs` in `haskell-defaults.nix` to point to the latest `mtl`/`transformers`, but it feels really wrong. It seems like a regression compared to my old `cabal-install`-based workflow, where I always got the latest `mtl`/`transformers` for free.

Is there a trick I have missed to fix that ?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5649
