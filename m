From: "TikhonJelvis" <TikhonJelvis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package Glob (0.7.10) not building on OS X
Date: Fri, 05 Aug 2016 00:16:19 +0000
Message-ID: <17520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17520
X-GitHub-Login: TikhonJelvis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The Haskell package `Glob` is not building because the name of a module in its test suite does not match its file name.
### Steps to reproduce
```
> nix-env -f "<nixpkgs>" -iA haskellPackages.Glob
...
Preprocessing test suite 'glob-tests' for Glob-0.7.10...

Tests/Utils.hs:3:8: error:
    File name does not match module name:
    Saw: ‘Utils’
    Expected: ‘Tests.Utils’
builder for ‘/nix/store/fs69ijnahpmdl4hghi3z0s31h12sj47l-Glob-0.7.10.drv’ failed with exit code 1
error: build of ‘/nix/store/fs69ijnahpmdl4hghi3z0s31h12sj47l-Glob-0.7.10.drv’ failed
```
I omitted a bunch of output in between running the command and getting the error. I can add it if it seems relevant.
## Technical details
- System: OS X 10.11.4
- Nix version: 1.11.2
- Nixpkgs version: 16.09pre87924.ea9d390

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17520
