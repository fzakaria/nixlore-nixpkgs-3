From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Sun, 18 Nov 2018 11:27:15 +0000
Message-ID: <41340.c439685569@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-439685569
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just like @2mol, I'm seeing this on Mac OS X in the linker when compiling `Setup.hs`.

This can be reproduced by trying to build Termonad on Mac OS X.  You should see this error on the current `master` branch of Termonad  (for posterity, this is commit https://github.com/cdepillabout/termonad/tree/09942c44eb5bf57fe95deedbbe601ecbdc0a9bf5):

```sh
$ git clone git@github.com:cdepillabout/termonad.git
$ nix-build
...
building '/nix/store/4f1c2pnzhh07vxq54s7q2ib5y6xrwndx-gi-gdk-3.0.16.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/dxljd69cp3m5cgfl53h0fjbq202m0fm7-ghc-8.4.4.
unpacking sources
unpacking source archive /nix/store/fab0pd9x1x2w949a33lsl3m1mkbh4890-gi-gdk-3.0.16.tar.gz
source root is gi-gdk-3.0.16
setting SOURCE_DATE_EPOCH to timestamp 1526109557 of file gi-gdk-3.0.16/stack.yaml
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/private/var/folders/1b/r0tb60rs58jbyrp6fcbhy62h0000gn/T/nix-build-gi-gdk-3.0.16.drv-0/setup-package.conf.d -j12 -threaded
[1 of 1] Compiling Main             ( Setup.hs, /private/var/folders/1b/r0tb60rs58jbyrp6fcbhy62h0000gn/T/nix-build-gi-gdk-3.0.16.drv-0/Main.o )
Linking Setup ...
clang-5.0: warning: argument unused during compilation: '-nopie' [-Wunused-command-line-argument]
/nix/store/l928iaj0m48lfb7dib6h7p22d50l566x-clang-wrapper-5.0.2/bin/cc: line 183: /nix/store/9sczacl37p08kdw7c4a11cm05355088w-clang-5.0.2/bin/clang: Argument list too long
`cc' failed in phase `Linker'. (Exit code: 126)
builder for '/nix/store/4f1c2pnzhh07vxq54s7q2ib5y6xrwndx-gi-gdk-3.0.16.drv' failed with exit code 1
cannot build derivation '/nix/store/yn3vs02d1ns5l9w5rab7lbhw3jip3p7m-ghc-8.4.4-with-packages.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gdyn3143lydyg2151mjwyympjah1cvk9-termonad-with-packages-8.4.4.drv': 1 dependencies couldn't be built
error: build of '/nix/store/gdyn3143lydyg2151mjwyympjah1cvk9-termonad-with-packages-8.4.4.drv' failed
```

Here's the full log produced by passing `-v` to GHC:

https://gist.github.com/cdepillabout/5485f1160b8597eede7790a1722f5b5f

The bad line in question is the following, which occurs when linking `Setup.hs`.  This line is too long:

```
/nix/store/l928iaj0m48lfb7dib6h7p22d50l566x-clang-wrapper-5.0.2/bin/cc -fno-stack-protector -DTABLES_NEXT_TO_CODE -o Setup -lm -no-pie -fno-common -U__PIC__ -D__PIC__ -Wl,-no_compact_unwind /private/var/folders/1b/r0tb60rs58jbyrp6fcbhy62h0000gn/T/nix-build-gi-gdk-3.0.16.drv-0/Main.o -L/nix/store/p20qnkan97c32bxly68ldrwsjl24ifwq-haskell-gi-0.21.5/lib/ghc-8.4.4/x86_64-osx-ghc-8.4.4/haskell-gi-0.21.5-8TMPbZXMdzR6DkzsG709n8 ...
```

In https://github.com/NixOS/nixpkgs/pull/49552#issuecomment-438524235, @matthewbauer was saying that this problem is already fixed in nixpkgs, but maybe it is not?  Or maybe it is only still broken on Mac OS X?  The above code compiles correctly on Linux.

The above code is building with a version of nixpkgs from a few days ago.
