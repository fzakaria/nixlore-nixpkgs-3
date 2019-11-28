From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: add option to use wolfssl backend
Date: Thu, 28 Nov 2019 13:32:20 +0000
Message-ID: <74484.rc351780298@nixpkgs.nixlore.dev>
In-Reply-To: <74484.patch.f8c9912471f6@nixpkgs.nixlore.dev>
References: <74484@nixpkgs.nixlore.dev> <74484.patch.f8c9912471f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74484#discussion_r351780298
X-GitHub-Login: andir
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

Doesn't this also apply for the wolfssl backend?
