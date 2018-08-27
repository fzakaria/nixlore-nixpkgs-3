From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cabal-helper 0.8.0.2 miss dependencies in nixos
Date: Mon, 27 Aug 2018 01:28:31 +0000
Message-ID: <45515.c416089736@nixpkgs.nixlore.dev>
In-Reply-To: <45515@nixpkgs.nixlore.dev>
References: <45515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45515#issuecomment-416089736
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can get cabal-helper-0.8.0.2 by this method.

```
[nix-shell:~/test/haskell-nix/project0]$ ghc-pkg list | grep cabal-helper
    cabal-helper-0.8.0.2
```
But I can't have it from 0.8.1.0 and the above.

```
building '/nix/store/jdsq5ggrjpd2pzjq0405npcr3z5klkmy-all-cabal-hashes-component-cabal-helper-0.8.1.0.drv'...
tar: */cabal-helper/0.8.1.0/cabal-helper.json: Not found in archive
tar: */cabal-helper/0.8.1.0/cabal-helper.cabal: Not found in archive
tar: Exiting with failure status due to previous errors
builder for '/nix/store/jdsq5ggrjpd2pzjq0405npcr3z5klkmy-all-cabal-hashes-component-cabal-helper-0.8.1.0.drv' failed with exit code 2
cannot build derivation '/nix/store/5y0q9095n32jfdpkvq10m37a8qr5yb79-cabal2nix-cabal-helper-0.8.1.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/5y0q9095n32jfdpkvq10m37a8qr5yb79-cabal2nix-cabal-helper-0.8.1.0.drv' failed
(use '--show-trace' to show detailed location information)

```
