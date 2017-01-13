From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 05:08:30 +0000
Message-ID: <21388.rc95938672@nixpkgs.nixlore.dev>
In-Reply-To: <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev> <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#discussion_r95938672
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
> @@ -210,7 +214,12 @@ in
>  # We need all these X libraries when building AWT with GTK+.
>  assert x11Support -> (filter (x: x == null) ([ gtk2 libart_lgpl ] ++ xlibs)) == [];
>  
> -stdenv.mkDerivation ({
> +stdenv.mkDerivationWithCrossArg ( hostCrossSystem:
> +  let
> +    targetCrossSystem = if cross != null then cross else hostCrossSystem;

Please comment when `targetCrossSystem` is non-null, I presume this is is a function of `build` and `host` and `target` being equal or not equal in some combination.
