From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Sat, 13 Oct 2018 13:43:34 +0000
Message-ID: <48317.rc224960503@nixpkgs.nixlore.dev>
In-Reply-To: <48317.rc224960246@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev> <48317.rc224960246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#discussion_r224960503
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/generic.nix b/pkgs/development/libraries/gnutls/generic.nix
> @@ -30,7 +30,7 @@ stdenv.mkDerivation {
>  
>    preConfigure = "patchShebangs .";
>    configureFlags =
> -    lib.optional stdenv.isLinux "--with-default-trust-store-file=/etc/ssl/certs/ca-certificates.crt"
> +    lib.optional stdenv.isLinux "--with-default-trust-store-file=${cacert}/etc/ssl/certs/ca-bundle.crt"

No, it does not allow to override the cert store. As far as I understand, the only way to make this happen is to patch in `SSL_CERT_FILE` support into GnuTLS.
