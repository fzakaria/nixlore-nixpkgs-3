From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darwin.stdenv: remove openssl
Date: Wed, 14 Dec 2016 21:33:27 +0000
Message-ID: <21101.rc92493940@nixpkgs.nixlore.dev>
In-Reply-To: <21101.patch.c1e3237e1e70@nixpkgs.nixlore.dev>
References: <21101@nixpkgs.nixlore.dev> <21101.patch.c1e3237e1e70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21101#discussion_r92493940
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libarchive/default.nix b/pkgs/development/libraries/libarchive/default.nix
> @@ -20,23 +25,32 @@ stdenv.mkDerivation rec {
> [...]
>    preFixup = ''
> +  '' + optionalString withLzo ''
>      sed -i $lib/lib/libarchive.la \
> -      -e 's|-lcrypto|-L${openssl.out}/lib -lcrypto|' \
>        -e 's|-llzo2|-L${lzo}/lib -llzo2|'
> +  '' + optionalString withOpenssl ''
> +    sed -i $lib/lib/libarchive.la \
> +      -e 's|-lcrypto|-L${openssl.out}/lib -lcrypto|

I missed a quote here.
