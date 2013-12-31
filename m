From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithPackages collision with haskellPlatform
Date: Tue, 31 Dec 2013 15:49:05 +0000
Message-ID: <1438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1438
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ echo '(import <nixpkgs> {}).haskellPackages.ghcWithPackages (s: [ s.haskellPlatform ] )' | nix-build - 
these derivations will be built:
  /nix/store/8v4i9drfi38zp6hnfqw7x2zqz4fv3h4g-haskell-env-ghc-7.6.3.drv
building path(s) `/nix/store/if59xaf439336xdvihj3zn9cv9shzv09-haskell-env-ghc-7.6.3'
building /nix/store/if59xaf439336xdvihj3zn9cv9shzv09-haskell-env-ghc-7.6.3
collision between `/nix/store/zfzba7vvd2mkqyrmdfjwv0b86w1i1ik6-ghc-7.6.3/bin/haddock' and `/nix/store/qbw53yfah0n6gsrysq8cri0lhlfsracg-haskell-haddock-ghc7.6.3-2.13.2/bin/haddock' at /nix/store/9z6d76pz8rr7gci2n3igh5dqi7ac5xqj-builder.pl line 72.
builder for `/nix/store/8v4i9drfi38zp6hnfqw7x2zqz4fv3h4g-haskell-env-ghc-7.6.3.drv' failed with exit code 2
error: build of `/nix/store/8v4i9drfi38zp6hnfqw7x2zqz4fv3h4g-haskell-env-ghc-7.6.3.drv' failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1438
