From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cyrus-sasl: Remove private libs from .la files (fixes spice build)
Date: Fri, 07 Dec 2018 10:34:32 +0000
Message-ID: <51651.rc239762164@nixpkgs.nixlore.dev>
In-Reply-To: <51651.rc239759446@nixpkgs.nixlore.dev>
References: <51651@nixpkgs.nixlore.dev> <51651.rc239759446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51651#discussion_r239762164
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/cyrus-sasl/default.nix b/pkgs/development/libraries/cyrus-sasl/default.nix
> @@ -44,6 +39,7 @@ stdenv.mkDerivation rec {
>    postInstall = ''
>      for f in $out/lib/*.la $out/lib/sasl2/*.la; do
>        substituteInPlace $f --replace "${openssl.dev}/lib" "${openssl.out}/lib"
> +      sed -i $f -e 's,-lresolv\|-lgssapi_krb5\|-lkrb5\|-lk5crypto\|-lcom_err,,g'

It comes from here:

https://github.com/cyrusimap/cyrus-sasl/blob/master/m4/sasl2.m4#L121

I would say there are two options: Either put `kerberos` in `propagatedBuildInputs` or disable `kerberos` for cyrus-sasl (maybe enabling via flags would work too).
