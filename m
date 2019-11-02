From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Sat, 02 Nov 2019 12:11:26 +0000
Message-ID: <71318.rc341809072@nixpkgs.nixlore.dev>
In-Reply-To: <71318.patch.c12850a74ce2@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev> <71318.patch.c12850a74ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#discussion_r341809072
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,8 +1,14 @@
> -{ stdenv, fetchurl, pkgconfig, vpnc, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib } :
> +{ stdenv, fetchurl, pkgconfig, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
>  
>  assert (openssl != null) == (gnutls == null);
>  
> -stdenv.mkDerivation rec {
> +let vpnc = fetchgit {

Why is this different from the vpnc package? If possible it would be better to use `vpnc.src` instead so it gets updated consistently.
