From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 11:47:42 +0000
Message-ID: <571493.rc4229754629@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.0cd537ac4e63@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.0cd537ac4e63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4229754629
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009114742.guWg9vzRyhSnV_B8xMj-zxV7TK_qUGAlMry0Avjy1Gk@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -49,6 +53,9 @@ let
>        withDocs ? false,
>        extraMeta ? { },
>      }:
> +    assert lib.assertMsg (
> +      !(enableValidatedFIPS && enableRecommendedFIPS)
> +    ) "enableValidatedFIPS and enableRecommendedFIPS are mutually exclusive";

Let's use `meta.problems` to hold assertions that cannot be attached to a single attribute.

We could prefix the problems `oenssl-internal-` so everyone will know that they are subject to changes.
