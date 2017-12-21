From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 18:54:21 +0000
Message-ID: <32629.rc158352115@nixpkgs.nixlore.dev>
In-Reply-To: <32629.rc156920917@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.rc156920917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158352115
X-GitHub-Login: dezgeg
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

It doesn't need to be specifically documented for Haskell since it should hold for all of nixpkgs: https://github.com/NixOS/nixpkgs/blob/master/doc/multiple-output.xml#L39
