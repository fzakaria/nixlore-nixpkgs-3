From: "OmnipotentEntity" <OmnipotentEntity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: quoted urls for RFC45, only the rebuilds
Date: Sat, 04 Apr 2020 18:58:35 +0000
Message-ID: <84130.rc403504324@nixpkgs.nixlore.dev>
In-Reply-To: <84130.rc403495496@nixpkgs.nixlore.dev>
References: <84130@nixpkgs.nixlore.dev> <84130.rc403495496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84130#discussion_r403504324
X-GitHub-Login: OmnipotentEntity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
> @@ -9,7 +9,7 @@ let
>    ihaskellSh = writeScriptBin "ihaskell-notebook" ''
>      #! ${stdenv.shell}
>      export GHC_PACKAGE_PATH="$(echo ${ihaskellEnv}/lib/*/package.conf.d| tr ' ' ':'):$GHC_PACKAGE_PATH"
> -    export PATH="${stdenv.lib.makeBinPath ([ ihaskellEnv jupyter ])}\${PATH:+':'}$PATH"
> +    export PATH="${stdenv.lib.makeBinPath ([ ihaskellEnv jupyter ])}'' + "\${PATH:+':'}" + ''$PATH"

Thanks for the feedback!  I was unaware of that syntax.  I'll update the commit.
