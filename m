From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packages.haskell.ghc843 no longer evaluates
Date: Wed, 07 Nov 2018 17:48:12 +0000
Message-ID: <49877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49877
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In `haskell-packages.nix`:

```
    ghc843 = callPackage ../development/haskell-modules {
      buildHaskellPackages = bh.packages.ghc843;
      ghc = bh.compiler.ghc843;
      compilerConfig = callPackage ../development/haskell-modules/configuration-ghc-8.4.x.nix { };
    };
```

However, there is no `compiler.ghc843` any longer, just `ghc844`.

Pinging @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49877
