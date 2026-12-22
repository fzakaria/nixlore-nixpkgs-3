From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Tue, 22 Dec 2026 14:28:45 +0000
Message-ID: <571493.rc5018677102@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235300034@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235300034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r5018677102
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222142845.Vy6LoVkdoCHvpR68NRitjk5Vc5D7M6WzmSwsx0k5EwI@z>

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

@h0nIg Are yoy still pushing this PR?
Would you like me to push a commit to expose the `openssl_*_fips` package attributes?
