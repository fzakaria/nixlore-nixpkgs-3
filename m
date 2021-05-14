From: "trobert" <trobert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Fri, 14 May 2021 18:58:54 +0000
Message-ID: <68780.rc632736043@nixpkgs.nixlore.dev>
In-Reply-To: <68780.rc623530254@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev> <68780.rc623530254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#discussion_r632736043
X-GitHub-Login: trobert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openconnect/default.nix b/pkgs/tools/networking/openconnect/default.nix
> @@ -1,6 +1,7 @@
> -{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib, fetchgit, darwin } :
> +{ lib, stdenv, fetchurl, pkg-config, openssl ? null, gnutls ? null, gmp, libxml2, p11-kit, libp11, stoken, zlib, fetchgit, darwin } :
>  
>  assert (openssl != null) == (gnutls == null);
> +assert (openssl != null) -> (libp11 != null);

I've now made it null when build with openssl
