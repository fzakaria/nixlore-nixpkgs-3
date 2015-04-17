From: "seppeljordan" <seppeljordan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Haskell package sdl2-ttf does not build
Date: Fri, 17 Apr 2015 15:18:57 +0000
Message-ID: <7429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7429
X-GitHub-Login: seppeljordan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use the new haskell-ng ecosystem and tried to install the sdl2-ttf library.  I defined a haskell "environment" in my `~/.nixpkgs/config.nix`

```
{
  cabal.libraryProfiling = true;
  packageOverrides =
    { pkgs, ... }: rec
    { cabal2nix = pkgs.haskellngPackages.cabal2nix;
      haskellEnv = pkgs.haskellngPackages.ghcWithPackages
        (p: with p;
      [ reactive-banana
        sdl2
        ieee754
        random
        primitive
        tf-random
        QuickCheck
      ]
    );
    };
}
```

This works just fine.  When I include `sdl2-ttf` in the package list then building process fails when building `sdl2-ttf`.  Downloading the package from upstream and building it manually with cabal works just fine (after pointing cabal to my profiles include and lib directory).

Here is the error message:

```
Building sdl2-ttf-0.2.0...
Preprocessing library sdl2-ttf-0.2.0...
[1 of 3] Compiling Graphics.UI.SDL.TTF.FFI ( dist/build/Graphics/UI/SDL/TTF/FFI.hs, dist/build/Graphics/UI/SDL/TTF/FFI.o )
[2 of 3] Compiling Graphics.UI.SDL.TTF.Types ( dist/build/Graphics/UI/SDL/TTF/Types.hs, dist/build/Graphics/UI/SDL/TTF/Types.o )
[3 of 3] Compiling Graphics.UI.SDL.TTF ( dist/build/Graphics/UI/SDL/TTF.hs, dist/build/Graphics/UI/SDL/TTF.o )

cbits/rendering.c:1:23:
     fatal error: rendering.h: No such file or directory
     #include "rendering.h"
                           ^
compilation terminated.
builder for ‘/nix/store/ld1iy4zp0kz3aw9zz3bdq7mjf591z199-haskell-sdl2-ttf-0.2.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/8k315b4av3848cq1mx40l2lfdp2pzd7g-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/8k315b4av3848cq1mx40l2lfdp2pzd7g-ghc-7.8.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7429
