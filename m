From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Tue, 03 Jul 2018 18:25:37 +0000
Message-ID: <41939.rc199908362@nixpkgs.nixlore.dev>
In-Reply-To: <41939.rc199605910@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev> <41939.rc199605910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#discussion_r199908362
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -284,14 +276,13 @@ stdenv.mkDerivation ({
>    # dependencies for the build machine.
>    #
>    # pkgs* arrays defined in stdenv/setup.hs
> -  + (optionalString useSeparateSetupDb ''
> +  + ''

Ok but the separate setup db thing could still be an issue. Here is the line that is hitting argmax:

```
ghc -package-db=/var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T//setup-package.conf.d -j4 -threaded --make -o Setup -odir /var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/ -hidir /var/folders/l4/v2k_52x55r3_bf4cty3g4bg00000gn/T/ Setup.hs
```

GHC must not know how to deal with ARGMAX correctly in package-db.
