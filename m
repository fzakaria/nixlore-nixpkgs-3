From: "rpearce" <rpearce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How do you work around broken haskell packages?
Date: Sun, 26 Apr 2020 14:37:08 +0000
Message-ID: <83383.c619562476@nixpkgs.nixlore.dev>
In-Reply-To: <83383@nixpkgs.nixlore.dev>
References: <83383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83383#issuecomment-619562476
X-GitHub-Login: rpearce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(hopefully this is helpful...)

I'm currently writing a blog post on using hakyll with nix (update: https://robertwpearce.com/hakyll-pt-6-pure-builds-with-nix.html), and an issue with unavailable or broken dependencies came up. I found this blog post, https://turbomack.github.io/posts/2020-02-17-cabal-flags-and-nix.html, and it helped me reach this point for a `release.nix` file:
```nix
{ compiler ? "ghc883"
, sources ? import ./nix/sources.nix
}:

let
  overlay = _: pkgz: {
    niv = import sources.niv { };
  };

  pkgs = import sources.nixpkgs {
    config = {
      packageOverrides = pkgz: rec {
        haskell = pkgz.haskell // {
          packages = pkgz.haskell.packages // {
            ${compiler} = pkgz.haskell.packages.${compiler}.override {
              overrides = hpNew: hpOld: rec {
                hakyll = hpOld.hakyll.overrideAttrs(oldAttrs: {
                  configureFlags = "-f watchServer -f previewServer";
                  patches = [ ./hakyll.patch ];
                });

                project = hpNew.callCabal2nix "hakyll-nix-example" ./. { };
              };
            };
          };
        };
      };
    };
    overlays = [ overlay ];
  };

  haskellPackages = pkgs.haskell.packages.${compiler};
in
  {
    project = haskellPackages.project;

    shell = haskellPackages.shellFor {
      packages = p: with p; [
        haskellPackages.project
      ];
      buildInputs = with haskellPackages; [
        ghcid
        hlint
        niv
        #ormolu
        pkgs.cacert
        pkgs.nix
      ];
      withHoogle = true;
    };
  }
```
(If you don't use [`niv`](https://github.com/nmattia/niv) already, I'd consider giving it a shot, for it makes it super easy to maintain pinned versions of any package (as opposed to manually doing `nix-prefetch-url` or `nix-prefetch-git`).)

The `hakyll.patch` file is the result of
1. forking the original hakyll project
1. making the changes that fix the build in nix
1. `$ git diff > hakyll.patch`
1. including that file in my project
    ```diff
    diff --git a/hakyll.cabal b/hakyll.cabal
    index fcded8d..9746f20 100644
    --- a/hakyll.cabal
    +++ b/hakyll.cabal
    @@ -199,7 +199,7 @@ Library
       If flag(previewServer)
         Build-depends:
           wai             >= 3.2   && < 3.3,
    -      warp            >= 3.2   && < 3.3,
    +      warp,
           wai-app-static  >= 3.1   && < 3.2,
           http-types      >= 0.9   && < 0.13,
           fsnotify        >= 0.2   && < 0.4
    ```
The key part is the `packageOverrides` bit:
```nix
packageOverrides = pkgz: rec {
  haskell = pkgz.haskell // {
    packages = pkgz.haskell.packages // {
      ${compiler} = pkgz.haskell.packages.${compiler}.override {
        overrides = hpNew: hpOld: rec {
          hakyll = hpOld.hakyll.overrideAttrs(oldAttrs: {
            configureFlags = "-f watchServer -f previewServer";
            patches = [ ./hakyll.patch ];
          });

          project = hpNew.callCabal2nix "hakyll-nix-example" ./. { };
        };
      };
    };
  };
};
```
Hope that helps!
