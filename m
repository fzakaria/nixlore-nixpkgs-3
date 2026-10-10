From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl: add FIPS feature for 3.x openssl
Date: Sat, 10 Oct 2026 12:54:01 +0000
Message-ID: <571493.rc4237675604@nixpkgs.nixlore.dev>
In-Reply-To: <571493.rc4235279835@nixpkgs.nixlore.dev>
References: <571493@nixpkgs.nixlore.dev> <571493.rc4235279835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571493#discussion_r4237675604
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261010125401.v66-eIrJ9mgEfZvwxwHkLBPk4SOvPE3_kIM53XNS-VA@z>

> diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
> @@ -402,6 +447,40 @@ let
>        // extraMeta;
>      });
>  
> +  # FIPS 140-3 validated provider built from OpenSSL 3.1.2.
> +  # OpenSSL policy: a provider built from a validated 3.x release can be used with any other 3.x release.
> +  # We build this once and copy fips.so into whichever package has enableFIPS = true (3.x only).
> +  fipsProvider =

this is explicitly out of scope, the fipsProvider is internal only and must not get exposed. It is really just the fipsProvider, not a complete openssl. why exposing?
