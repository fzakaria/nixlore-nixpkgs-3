From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv, cacert: $NIX_SSL_CERT_FILE changes
Date: Thu, 09 May 2019 08:02:09 +0000
Message-ID: <61179.rc282377470@nixpkgs.nixlore.dev>
In-Reply-To: <61179.rc282368173@nixpkgs.nixlore.dev>
References: <61179@nixpkgs.nixlore.dev> <61179.rc282368173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61179#discussion_r282377470
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
> @@ -646,9 +646,12 @@ fi
> [...]
> -# Prevent OpenSSL-based applications from using certificates in
> -# /etc/ssl.
> +# Prevent SSL libraries from using certificates in /etc/ssl, unless set explicitly.
>  # Leave it in shells for convenience.
> +if [ -z "${NIX_SSL_CERT_FILE:-}" ] && [ -z "${IN_NIX_SHELL:-}" ]; then
> +  export NIX_SSL_CERT_FILE=/no-cert-file.crt
> +fi
> +# Another variant left for compatibility.

:heart:  see the new commit.
