From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell generic-builder: Always use separate pkg db for custom setup
Date: Mon, 02 Jul 2018 20:06:14 +0000
Message-ID: <41939.rc199605910@nixpkgs.nixlore.dev>
In-Reply-To: <41939.patch.f8ec07e836df@nixpkgs.nixlore.dev>
References: <41939@nixpkgs.nixlore.dev> <41939.patch.f8ec07e836df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41939#discussion_r199605910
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

@ericson2314 I think this is causing the ARGMAX issue lately - this gives us way more --extra-*-dirs than we used to have. Can we be smarter at avoiding duplicates here? ```buildPkgDb``` will add to arg length much more than ordinary -L stuff.
