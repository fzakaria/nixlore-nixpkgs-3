From: "CapSel" <CapSel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't install ghc 7.4.2
Date: Tue, 20 Dec 2016 21:40:50 +0000
Message-ID: <21319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21319
X-GitHub-Login: CapSel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm trying to do installation according to instructions from https://github.com/wavewave/nix-build-ghc-android.

I've found command that causes failure in drv script, its:
find . -type f -perm +100 \\

drv script is located (at my computer) here:
/nix/store/bkh5xcc9slfl0s2c1laxqr0d59s4vhrk-ghc-7.4.2-binary.drv

Manual page of find describes -perm +mode as deprecated since 2005 and tells to use -perm /mode.

### Steps to reproduce
follow https://github.com/wavewave/nix-build-ghc-android


## Technical details

* System: gentoo (upgraded yesterday)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: "17.03pre97534.5ed1aee"

building path(s) ‘/nix/store/1gcrmf1rvqvdrgvvk16f6n6a9xly1ad6-ghc-7.4.2-binary’
unpacking sources
unpacking source archive /nix/store/whvcw69m0icsf4360jlrjw1cp51n7hhc-ghc-7.4.2-x86_64-unknown-linux.tar.bz2
source root is ghc-7.4.2
'/nix/store/1gcrmf1rvqvdrgvvk16f6n6a9xly1ad6-ghc-7.4.2-binary/lib/libncursesw.so.5' -> '/nix/store/zcr8w894s8p0h8yfdavmqbvpxhz2pzgl-ncurses-6.0/lib/libncurses.so'
find: invalid mode '+100'
builder for ‘/nix/store/bkh5xcc9slfl0s2c1laxqr0d59s4vhrk-ghc-7.4.2-binary.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/ij0iql284fry118xjpnjq3qas49v02m6-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/ij0iql284fry118xjpnjq3qas49v02m6-ghc-7.8.4.drv’ failed
/usr/bin/nix-shell: failed to build all dependencies

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21319
