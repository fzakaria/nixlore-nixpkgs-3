From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Sat, 10 Oct 2026 12:57:58 +0000
Message-ID: <571493.rc4237688521@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235300034@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235300034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4237688521
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010125758.X4gL5gd5LkCa2Sb4liWOx8Ccb0XWBA-lo1SiNsz1Mg0@z>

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

rather than doing this within common (not a good idea, recursion problem), it should be explicit -> overrideAttrs outside.

```
  --- a/pkgs/development/libraries/openssl/default.nix
  +++ b/pkgs/development/libraries/openssl/default.nix
  @@ -493,7 +493,10 @@ in
     openssl_3_5 = (common {
       version = "3.5.8";
       hash = "sha256-qPhKOZGOxkFc52XZtCnTE7qXuBQxacFy5zS5UURk9bI=";
       ...
  -  };
  +  }).overrideAttrs (o: {
  +    passthru = o.passthru // {
  +      tests = o.passthru.tests // {
  +        fips = o.finalPackage.override { enableFIPS = true; };
  +      };
  +    };
  +  });

     openssl_3_6 = (common {
       version = "3.6.5";
       hash = "sha256-ohV8KDDv3sN4iTmwDJsGODBtPwu7dtxIMu5QO7OX35g=";
       ...
  -  };
  +  }).overrideAttrs (o: {
  +    passthru = o.passthru // {
  +      tests = o.passthru.tests // {
  +        fips = o.finalPackage.override { enableFIPS = true; };
  +      };
  +    };
  +  });
```

However what about exposing `openssl_3_5_fips` / `openssl_3_6_fips` as top level attributes? I don't want to name it `openssl_fips_3_6` as it might indicate there may be a `openssl_fips` which depends on the default openssl version (and may lack a certified provider)
