From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Sat, 10 Oct 2026 19:14:57 +0000
Message-ID: <571493.rc4238872055@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235279835@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235279835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4238872055
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010191457.Pm9a-cGokK4uhSkjjVI_M2XNdtTXFf_LFOZKf1t-Vmk@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -402,6 +447,40 @@ let
>        // extraMeta;
>      });
>  
> +  # FIPS 140-3 validated provider built from OpenSSL 3.1.2.
> +  # OpenSSL policy: a provider built from a validated 3.x release can be used with any other 3.x release.
> +  # We build this once and copy fips.so into whichever package has enableFIPS = true (3.x only).
> +  fipsProvider =

You're rignt.


I can no linger recall why I had thought exposing it may ease overriding.


For overriding, giving the user an attribute to override, such as `openssl.passthru.fipsProvider`, is enough.
(Let's avoid blocking the PR anyway. It can be done later.)
