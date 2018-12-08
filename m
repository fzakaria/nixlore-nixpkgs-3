From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-sasl: Remove private libs from .la files (fixes spice build)
Date: Sat, 08 Dec 2018 04:30:46 +0000
Message-ID: <51651.rc239993216@nixpkgs.nixlore.dev>
In-Reply-To: <51651.rc239759446@nixpkgs.nixlore.dev>
References: <51651@nixpkgs.nixlore.dev> <51651.rc239759446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51651#discussion_r239993216
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -44,6 +39,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      for f in $out/lib/*.la $out/lib/sasl2/*.la; do
>        substituteInPlace $f --replace "${openssl.dev}/lib" "${openssl.out}/lib"
> +      sed -i $f -e 's,-lresolv\|-lgssapi_krb5\|-lkrb5\|-lk5crypto\|-lcom_err,,g'

Just wanted to mention that the commit that added `pruneLibtoolFiles` setup hook has some very useful notes on how to handle `.la` files - https://github.com/NixOS/nixpkgs/commit/fd97db43bcb05e37f6bb77f363f1e1e239d9de53
