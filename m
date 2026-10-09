From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 14:43:44 +0000
Message-ID: <571493.rc4231345073@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4229754629@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4229754629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4231345073
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009144344.9F7vtddv6K4Op6rFcFKStM5YgeJ3vGqH2uyGpPaDPsk@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -49,6 +53,9 @@ let
>        withDocs ? false,
>        extraMeta ? { },
>      }:
> +    assert lib.assertMsg (
> +      !(enableValidatedFIPS && enableRecommendedFIPS)
> +    ) "enableValidatedFIPS and enableRecommendedFIPS are mutually exclusive";

not necessary anymore
