From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 23:11:10 +0000
Message-ID: <571493.rc4235300034@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.0cd537ac4e63@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.0cd537ac4e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4235300034
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009231110.DeB2N7XxDPMbYW02X8aZWiQs1qsGmrUn36C2BQqZHLk@z>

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

Could we add the openssl packages with FIPS to `passthru.tests`? I would like to be sure that they at least build successfully.

(I'm unfamiliar with the tooling around FIPS. You could also incorporate it with the checks here or in future changes.)
