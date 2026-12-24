From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: add FIPS feature for openssl
Date: Thu, 24 Dec 2026 19:56:26 +0000
Message-ID: <571493.rc5049772403@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235300034@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235300034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r5049772403
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224195626.4osZHE68ygV96aaItteipwsi37RAo2APeFutjzaHj3I@z>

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

done, also updated fips to 3.5.9 which is certified in the meantime: https://openssl-corporation.org/blog/fips-provider-3-5-9-validated-post-quantum-included.html
