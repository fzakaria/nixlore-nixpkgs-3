From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/44] [WIP] mingw-w64 for haskell cross compilation with ghc.
Date: Sun, 29 Apr 2018 21:54:23 +0000
Message-ID: <37254.rc184896250@nixpkgs.nixlore.dev>
In-Reply-To: <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev> <37254.patch.461b7bb9813a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254#discussion_r184896250
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -182,7 +189,21 @@ let
> [...]
>    ghcEnv = ghc.withPackages (p: haskellBuildInputs);
>  
> -  setupCommand = "./Setup";
> +  simpleSetup = buildHaskellPackages.setup {};
> +  configureSetup = buildHaskellPackages.setup { setupHs = ''
> +  import Distribution.Simple
> +  main = defaultMainWithHooks autoconfUserHooks
> +'';

`inherit setupHaskellDepends`, I guess.
