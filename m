From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 14 Dec 2017 11:37:29 +0000
Message-ID: <32629.rc156920917@nixpkgs.nixlore.dev>
In-Reply-To: <32629.r83474834@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.r83474834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r156920917
X-GitHub-Login: peti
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

My understanding is that a reference like `alex` refers to the output by default that's defined *first*. Is that correct?

If that is so indeed, then we should make sure that the first output defined by Haskell packages is the one containing the binaries so that these references don't need to be wrapped in `getBin` all the time.
