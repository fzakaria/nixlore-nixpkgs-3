From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Sat, 10 Oct 2026 19:23:33 +0000
Message-ID: <571493.rc4238897502@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235300034@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235300034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4238897502
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010192333.aSU8ErLJn6KKVEm6GUu6LGDq2kRxOnPVPgpMxxzm2dA@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -375,6 +415,11 @@ let
> [...]
> +        ''
> +        + lib.optionalString enableFIPS ''
> +          OPENSSL_CONF=/dev/null $bin/bin/openssl fipsinstall \
> +            -out $etc/etc/ssl/fipsmodule.cnf \
> +            -module $out/lib/ossl-modules/fips.so
>          '';
>  
>        passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;

> However what about exposing openssl_3_5_fips / openssl_3_6_fips as top level attributes? I don't want to name it openssl_fips_3_6 as it might indicate there may be a openssl_fips which depends on the default openssl version (and may lack a certified provider)

I'm in favour of exposing them, and the reasoning behind the naming scheme is sound.

That said, the maintainer should have a say regarding new openssl variants.

Pinging @thillux @balsoft @andir @pyrox0 for inputs.
