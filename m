From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "octaveFull" fails to build
Date: Sun, 20 Nov 2016 22:00:23 +0000
Message-ID: <20589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20589
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `octaveFull` package fails to build with:
```
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/ld: cannot find -ltiff
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/ld: cannot find -llzma
/nix/store/9kxhc2f3j5lcyh00zcrifvfly33n5m4r-binutils-2.27/bin/ld: cannot find -ljpeg
```
Seems like some libraries are simply missing. Found while building portaudio's reverse dependencies.

### Steps to reproduce
```
nix-build '<nixpkgs>' -A octaveFull
```
## Technical details

Fails on NixOS and Gentoo hosting Nix.
```
nix-env (Nix) 1.11.4
nixpkgs "17.03pre95922.13491f9"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20589
