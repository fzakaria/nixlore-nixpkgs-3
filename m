From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Fri, 15 Dec 2017 12:31:18 +0000
Message-ID: <32629.rc157190410@nixpkgs.nixlore.dev>
In-Reply-To: <32629.rc156920917@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.rc156920917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r157190410
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/halvm/2.4.0.nix b/pkgs/development/compilers/halvm/2.4.0.nix
> @@ -20,9 +20,9 @@ stdenv.mkDerivation rec {
>      sed -ie 's|ld |${targetPackages.stdenv.cc.bintools}/bin/ld |g' src/scripts/ldkernel.in
>    '';
>    configureFlags = stdenv.lib.optional (!enableIntegerSimple) [ "--enable-gmp" ];
> -  propagatedNativeBuildInputs = [ alex happy ];
> +  propagatedNativeBuildInputs = [ (stdenv.lib.getBin alex) (stdenv.lib.getBin happy) ];

`bin` is the first one, this code is just trying to be explicit.

See https://github.com/NixOS/nixpkgs/blob/haskell-outputs-bin-etc-lib/pkgs/development/haskell-modules/generic-builder.nix#L204-L212
