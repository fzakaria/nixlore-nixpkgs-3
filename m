From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gi-pango: build failure, missing cairo dependency
Date: Mon, 27 Mar 2017 22:47:03 +0000
Message-ID: <18795.c289608680@nixpkgs.nixlore.dev>
In-Reply-To: <18795@nixpkgs.nixlore.dev>
References: <18795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18795#issuecomment-289608680
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think the fix for this works on Mac OS:

```
nix-shell -p 'pkgs.haskell.packages.ghc802.ghcWithPackages (ps: with ps; [ gi-pango ])'

(...)

** (process:34263): WARNING **: Failed to load shared library 'libcairo-gobject.2.dylib' referenced by the typelib: dlopen(libcairo-gobject.2.dylib, 9): image not found
Could not resolve symbol "cairo_gobject_context_get_type" in namespace "cairo"
CallStack (from HasCallStack):
error, called at lib/Data/GI/CodeGen/LibGIRepository.hs:141:8 in
haskell-gi-0.20-3qNcFwEKwF5EdLezopx8Mz:Data.GI.CodeGen.LibGIRepository
builder for ‘/nix/store/fhv025rwlpkvkk4shz9kjl12xjnb75p1-gi-pango-1.0.12.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/gsrfrb54slw6rwp6fcs89n8nmdqycc6w-ghc-8.0.2-with-packages.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/gsrfrb54slw6rwp6fcs89n8nmdqycc6w-ghc-8.0.2-with-packages.drv’ failed
/Users/hamish/.nix-profile/bin/nix-shell: failed to build all dependencies
```
