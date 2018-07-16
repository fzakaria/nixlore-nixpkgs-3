From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 16:54:35 +0000
Message-ID: <43559.rc202754476@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.a7f208fc124f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202754476
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -138,12 +138,12 @@ let
>    buildFlagsString = optionalString (buildFlags != []) (" " + concatStringsSep " " buildFlags);
>  
>    defaultConfigureFlags = [
> -    "--verbose" "--prefix=$out" "--libdir=\\$prefix/lib/\\$compiler" "--libsubdir=\\$pkgid"
> +    "--verbose" "--prefix=$out" "--libdir=\\$prefix/\\$compiler" "--libsubdir=\\$pkgid"

This seems weird. Is this a windows things?
