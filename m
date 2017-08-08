From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHC Head updates
Date: Tue, 08 Aug 2017 18:20:47 +0000
Message-ID: <28044.rc131992538@nixpkgs.nixlore.dev>
In-Reply-To: <28044.rc131983066@nixpkgs.nixlore.dev>
References: <28044@nixpkgs.nixlore.dev> <28044.rc131983066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28044#discussion_r131992538
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/head.nix b/pkgs/development/compilers/ghc/head.nix
> @@ -5,15 +5,15 @@
>    # If enabled GHC will be build with the GPL-free but slower integer-simple
>    # library instead of the faster but GPLed integer-gmp library.
>  , enableIntegerSimple ? false, gmp
> +, version ? "8.3.20170808"

This is how it ended up looking.

```
ghcWithVersion = pkgs.haskell.compiler.ghcHEAD.override { version = "8.3.20170726"; };
                                                                      
ghcVersion = pkgs.stdenv.lib.overrideDerivation ghcWithVersion (oldAttrs : {  
                      name = "ghc-8.3.20170726";                                 
                      src = pkgs.fetchgit {                                      
                       url = "git://git.haskell.org/ghc.git";                    
                       rev = "1a9aae88ec8f57393db4992748a7de08c54cfe61";         
                       sha256 = "06cjx9b8igmz9dh5zqfnpxy4ycq2wgbrayg9jnwvj1a08qbkzgd8";
              };}); 
```
