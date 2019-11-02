From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openconnect: Add darwin support
Date: Sat, 02 Nov 2019 13:44:48 +0000
Message-ID: <71318.rc341811643@nixpkgs.nixlore.dev>
In-Reply-To: <71318.rc341809072@nixpkgs.nixlore.dev>
References: <71318@nixpkgs.nixlore.dev> <71318.rc341809072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71318#discussion_r341811643
X-GitHub-Login: trobert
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

openconnect recommend this version over the script in the original vpnc package: 
> this updated version [...] has support for IPv6, and for running on Solaris and on newer Linux kernels amongst other bug fixes.

(ref [openconnect website](https://www.infradead.org/openconnect/vpnc-script.html))
