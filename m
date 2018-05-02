From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqsh: Fix darwin build
Date: Wed, 02 May 2018 22:14:27 +0000
Message-ID: <39883.rc185654748@nixpkgs.nixlore.dev>
In-Reply-To: <39883.patch.a953996534fb@nixpkgs.nixlore.dev>
References: <39883@nixpkgs.nixlore.dev> <39883.patch.a953996534fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39883#discussion_r185654748
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/sqsh/default.nix b/pkgs/development/tools/sqsh/default.nix
> @@ -17,11 +17,13 @@ in stdenv.mkDerivation rec {
> [...]
> +  '' + stdenv.lib.optionalString stdenv.isDarwin ''
> +    substituteInPlace configure --replace "libct.so" "libct.dylib"
>    '';
>  
>    enableParallelBuilding = true;
>  
> -  buildInputs = [ freetds readline ];
> +  buildInputs = [ freetds readline ] ++ stdenv.lib.optional stdenv.isDarwin libiconv;

We don't want to use conditionals here. It will be null on Glibc systems anyway.
