From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-sasl: Remove private libs from .la files (fixes spice build)
Date: Fri, 07 Dec 2018 10:28:32 +0000
Message-ID: <51651.rc239760368@nixpkgs.nixlore.dev>
In-Reply-To: <51651.rc239759446@nixpkgs.nixlore.dev>
References: <51651@nixpkgs.nixlore.dev> <51651.rc239759446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51651#discussion_r239760368
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -44,6 +39,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      for f in $out/lib/*.la $out/lib/sasl2/*.la; do
>        substituteInPlace $f --replace "${openssl.dev}/lib" "${openssl.out}/lib"
> +      sed -i $f -e 's,-lresolv\|-lgssapi_krb5\|-lkrb5\|-lk5crypto\|-lcom_err,,g'

Took it form the libsasl2.pc, where they're all listed as private libraries. Might be wrong though.
