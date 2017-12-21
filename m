From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Haskell multiple outputs: bin etc lib (take three)
Date: Thu, 21 Dec 2017 18:47:32 +0000
Message-ID: <32629.rc158350611@nixpkgs.nixlore.dev>
In-Reply-To: <32629.rc156920917@nixpkgs.nixlore.dev>
References: <32629@nixpkgs.nixlore.dev> <32629.rc156920917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32629#discussion_r158350611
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

I think that being explicit in this case is not an advantage since it makes the code harder to read without adding any functional benefit. People might be confused by those explicit calls, wondering: "Why is this necessary?" Personally, I'd be in favor of dropping `getBin` calls whereever possible. Rather than being explicit, we should document that `bin` can be relied upon to be the first `output` of all Haskell derivations.
