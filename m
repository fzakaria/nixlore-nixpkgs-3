From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Thu, 05 Jul 2018 05:38:22 +0000
Message-ID: <41939.rc200237709@nixpkgs.nixlore.dev>
In-Reply-To: <41939.rc199605910@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev> <41939.rc199605910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#discussion_r200237709
X-GitHub-Login: Ericson2314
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

OK huh that's really weird because I'd suspect that package db is super small. I think the real issue is having ghc as two *different* types of deps on native causes the setup hook to be run twice, which then without strict deps effectively causes the env hooks to be run twice more than they were without strict deps already.
