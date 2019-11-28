From: "malbarbo" <malbarbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add option to use wolfssl backend
Date: Thu, 28 Nov 2019 13:41:44 +0000
Message-ID: <74484.rc351784491@nixpkgs.nixlore.dev>
In-Reply-To: <74484.rc351780298@nixpkgs.nixlore.dev>
References: <74484@nixpkgs.nixlore.dev> <74484.rc351780298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74484#discussion_r351784491
X-GitHub-Login: malbarbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/default.nix b/pkgs/tools/networking/curl/default.nix
> @@ -67,10 +72,11 @@ stdenv.mkDerivation rec {
>        # to nss-cacert from the default profile.
>        "--without-ca-bundle"
>        "--without-ca-path"
> -      "--with-ca-fallback"
>        "--disable-manual"
> +      ( if sslSupport || gnutlsSupport then "--with-ca-fallback" else "--without-ca-fallback")

The issue here is that wolfssl does not build with `--with-ca-fallback`, so we only pass `--with-ca-fallback` for openssl and gnutls.
