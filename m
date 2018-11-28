From: "eburimu" <eburimu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xorg packages don't cross compile
Date: Wed, 28 Nov 2018 12:42:28 +0000
Message-ID: <51178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51178
X-GitHub-Login: eburimu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

More bad news I'm afraid.
```
 9287 [void@fermat:~/pi]$ sh ./xcb-proto.sh
 9288 these derivations will be built:
 9289   /nix/store/6z4fsn4ihi0vpsjaj5hyvgqp3vwml5vf-xcb-proto-1.13-armv7l-unknown-linux-gnueabihf.drv
 9290 building '/nix/store/6z4fsn4ihi0vpsjaj5hyvgqp3vwml5vf-xcb-proto-1.13-armv7l-unknown-linux-gnueabihf.drv'...
 9291 unpacking sources
 9292 unpacking source archive /nix/store/hrjhqp1b5zkvm6g6vqcadgs0dbzfjfdn-xcb-proto-1.13.tar.bz2
 9293 source root is xcb-proto-1.13
 9294 setting SOURCE_DATE_EPOCH to timestamp 1520241497 of file xcb-proto-1.13/xcbgen/Makefile.in
 9295 patching sources
 9296 updateAutotoolsGnuConfigScriptsPhase
 9297 configuring
 9298 configure flags: --prefix=/nix/store/zbabb6l8jsqjyxd67psbgk1xmc459z8i-xcb-proto-1.13-armv7l-unknown-linux-gnueabihf --build=x86_64-unknown-linux-gnu --host=armv7l-unknown-linux-gnueabihf
 9299 checking for a BSD-compatible install... /nix/store/9dajacm6s12cgqkc15zrrqgh26a1pd83-coreutils-8.30/bin/install -c
 9300 checking whether build environment is sane... yes
 9301 checking for armv7l-unknown-linux-gnueabihf-strip... armv7l-unknown-linux-gnueabihf-strip
 9302 checking for a thread-safe mkdir -p... /nix/store/9dajacm6s12cgqkc15zrrqgh26a1pd83-coreutils-8.30/bin/mkdir -p
 9303 checking for gawk... gawk
 9304 checking whether make sets $(MAKE)... yes
 9305 checking whether make supports nested variables... yes
 9306 checking for xmllint... no
 9307 configure: WARNING: xmllint not found; unable to validate against schema.
 9308 checking for a Python interpreter with version >= 2.5... none
 9309 configure: error: no suitable Python interpreter found
 9310 builder for '/nix/store/6z4fsn4ihi0vpsjaj5hyvgqp3vwml5vf-xcb-proto-1.13-armv7l-unknown-linux-gnueabihf.drv' failed with exit code 1
 9311 error: build of '/nix/store/6z4fsn4ihi0vpsjaj5hyvgqp3vwml5vf-xcb-proto-1.13-armv7l-unknown-linux-gnueabihf.drv' failed
```
### Steps to reproduce
```
 9283 [void@fermat:~/pi]$ cat ./xcb-proto.sh
 9284 #!/bin/sh
 9285 nix-build -I nixpkgs=/home/void/nixpkgs -E 'let t1 = import <nixpkgs> {}; in let pkgs = import <nixpkgs> { crossSystem = t1.lib.systems.examples.armv7l-hf-multiplatform // { system = "armv7l-linux"; }; }; in pkgs.xorg.xcbproto ' --show-trace
```
## Technical details

The code below in top-level/all-packages.nix doesn't work for cross compilation.
```
 13934 
 13935   # Use `lib.callPackageWith __splicedPackages` rather than plain `callPackage`                                                                                                                                                         
 13936   # so as not to have the newly bound xorg items already in scope,  which would                                                                                                                                                         
 13937   # have created a cycle.                                                                                                                                                                                                               
 13938   xorg = recurseIntoAttrs ((lib.callPackageWith __splicedPackages ../servers/x11/xorg {
 13939   }).overrideScope' (lib.callPackageWith __splicedPackages ../servers/x11/xorg/overrides.nix {
 13940     inherit (darwin) cf-private;
 13941     inherit (darwin.apple_sdk.frameworks) ApplicationServices Carbon Cocoa;
 13942     inherit (darwin.apple_sdk.libs) Xplugin;
 13943     bootstrap_cmds = if stdenv.isDarwin then darwin.bootstrap_cmds else null;
 13944     python = python2; # Incompatible with Python 3x                                                                                                                                                                                     
 13945     udev = if stdenv.isLinux then udev else null;
 13946     libdrm = if stdenv.isLinux then libdrm else null;
 13947     abiCompat = config.xorg.abiCompat # `config` because we have no `xorg.override`                                                                                                                                                     
 13948       or (if stdenv.isDarwin then "1.18" else null); # 1.19 needs fixing on Darwin                                                                                                                                                      
 13949   }) // { inherit xlibsWrapper; } );
 13950 
```
Basically, the problem can be stated as follows. In pkgs/servers/x11/xorg/override.nix, xcbproto has the following derivation:
```                                                                                                                                    
  94   xcbproto = super.xcbproto.overrideAttrs (attrs: {                                                                                                                                                                                       
  95     nativeBuildInputs = attrs.nativeBuildInputs ++ [ python ];                                                                                                                                                              
  96   });                                                                                               
```
Unfortunately, python in this nat. buil. input turns out to be the cross one. The following fixes the problem:
```                                                                                                                                    
  94   xcbproto = super.xcbproto.overrideAttrs (attrs: {                                                                                                                                                                                       
  95     nativeBuildInputs = attrs.nativeBuildInputs ++ [ buildPackages.python ];                                                                                                                                                              
  96   });                                                                                               
```
Obviously, this has to be done all packages w/ nat. bui. inp.'s. Maybe it is possible to fix all-packages.nix, any ideas?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51178
