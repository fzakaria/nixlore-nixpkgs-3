From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Fri, 09 Oct 2026 23:06:43 +0000
Message-ID: <571493.rc4235279835@nixpkgs.nixlore.dev>
In-Reply-To: <571493.patch.ea45bc5a9a9c@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.patch.ea45bc5a9a9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4235279835
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261009230643.SGq-G_p1mG5ZYSPfZEL49Uyun5LOjBRAse47M7y8gNU@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -402,6 +447,40 @@ let
>        // extraMeta;
>      });
>  
> +  # FIPS 140-3 validated provider built from OpenSSL 3.1.2.
> +  # OpenSSL policy: a provider built from a validated 3.x release can be used with any other 3.x release.
> +  # We build this once and copy fips.so into whichever package has enableFIPS = true (3.x only).
> +  fipsProvider =

I kinda hope we could expose this as something like `openssl-fips-provider_3`, but it can be done in future PRs without mass rebuilds, and require some additional consensus. Let's keep it as-is.
