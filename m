From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs unstable breaks stackage 7.XX
Date: Fri, 15 Dec 2017 09:00:56 +0000
Message-ID: <32704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32704
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ stack build --nix
...
error: attribute ‘ghc801’ missing, at (string):1:70
```

GHC801 was removed in 398b36431d6f08b4b9902a8e2d2d4eb0bd34e435

The easiest fix would be to alias `ghc801` to `ghc802`, but going forward we should discuss what is our advertised API for downstream package managers.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32704
