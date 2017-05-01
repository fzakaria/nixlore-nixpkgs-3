From: "ljli" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: override ghc containers version?
Date: Mon, 01 May 2017 21:28:32 +0000
Message-ID: <25045.c298437677@nixpkgs.nixlore.dev>
In-Reply-To: <25045@nixpkgs.nixlore.dev>
References: <25045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25045#issuecomment-298437677
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You shouldn't have to rebuild GHC. The [boot packages](https://ghc.haskell.org/trac/ghc/wiki/Commentary/Libraries/VersionHistory) always end up in the pkg-db that GHC sees during compilation, but when multiple packages are included newer packages take precedence. As long as all dependencies of your package can be build with the newer `containers`, all is good. I would either use `extend` on a pkg set or `overrideScope` on an individual package, the result should be the same. This "deep" overrides the dependency for all packages that rely on it. They have to be rebuilt then. Assuming `my-pkg` is already part of the package set otherwise you would have to `callPackage` it, too.
Example:
```
# my-pkg.nix
let pkgs = import <nixpkgs> {};
    my-haskell-pkgs = pkgs.haskell.packages.ghc802.extend (self: super: {
      containers = super.callPackage ./containers-0.5.8.2 {};
    });
in my-haskell-pkgs.my-pkg
```
With overrideScope:
```
...
pkgs.haskell.packages.ghc802.my-pkg.overrideScope (self: super: {
  containers = super.callPackage ./containers-0.5.8.2 {};
})
```
P.S.
To apply your customization you can either:
* Fork nixpkgs and edit the fork
* Use config.nix
* Employ the new [Overlays](https://nixos.org/nixpkgs/manual/#chap-overlays) infrastructure
* Import nixpkgs explicitly wherever you like

I use a combinaton of 1 and 4 mostly.
