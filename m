From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 08:19:33 +0000
Message-ID: <571493.rc4228104120@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.a6b36af2a3bf@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.a6b36af2a3bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4228104120
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009081933.aMyLktdZHz2gOd8bPGFeyjkGQoEjgcw-m-5mQQSTkqY@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -11,6 +11,10 @@
>    cryptodev,
>    withZlib ? false,
>    zlib,
> +  # use the FIPS 140-3 validated provider from OpenSSL 3.1.2 (3.x only)
> +  enableValidatedFIPS ? false,
> +  # build and activate fips.so from this package's own source (not FIPS 140-3 certified)
> +  enableRecommendedFIPS ? false,

Could we make the name more self-explanatory?

There's another possibility to have

```nix
{
  enableFIPS ? false,
  buildFIPSFromSrc ? false,
}: { }
```

This way we don't even need an assertion.

(I would imagine that most people want validated FIPS.)
