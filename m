From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Sat, 13 Oct 2018 19:03:29 +0000
Message-ID: <48317.rc224969165@nixpkgs.nixlore.dev>
In-Reply-To: <48317.rc224960246@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev> <48317.rc224960246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#discussion_r224969165
X-GitHub-Login: xeji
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

I don't feel comfortable with this solution. Yes, it's guaranteed to work on any system. But it kills any flexibility to add custom certs and makes GnuTLS unusable in environments that require them (unless you want to override `cacert`).

Unless we want to patch GnuTLS, I would suggest to leave it as is and document that GnuTLS  expects the certs in `/etc/ssl/certs/ca-certificates-crt`, so on non-NixOS systems the user should copy or symlink the cert bundle there. Of course that requires root access...
