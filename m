From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hoogle itself cannot be built using `ghcWithHoogle`
Date: Wed, 30 May 2018 19:16:02 +0000
Message-ID: <41279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41279
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @peti, in case this points to an infrastructure problem.

Using this command:
```
nix-build -E "(import <nixpkgs> {}).pkgs.haskell.packages.ghc822.ghcWithHoogle (p: [ p.hoogle ])"
```
I get this failure:
```
[59/140] haskeline... 0.01s
[60/140] haskell-src-exts... 0.14s
[61/140] CHANGES... hoogle: hseToItem failed, Add mode = embed support
CallStack (from HasCallStack):
  error, called at src/Input/Haddock.hs:78:47 in hoogle-5.0.17.3-JaNkzxYhqElLfDqrNAPOm8:Input.Haddock
builder for '/nix/store/hjrpsyksjbkljx3m3qqa5i88qyfhnav6-hoogle-local-0.1.drv' failed with exit code 1
cannot build derivation '/nix/store/97l9cipkyczik471il228sm0nj17xas5-ghc-8.2.2-with-packages.drv': 1 dependencies couldn't be built
error: build of '/nix/store/97l9cipkyczik471il228sm0nj17xas5-ghc-8.2.2-with-packages.drv' failed
```
Granted that since `hoogle` is included when using `ghcWithHoogle` this should not be a problem, so I'd marked this issue as low priority, this error surprised me.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41279
