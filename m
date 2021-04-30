From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openconnect: add support for pkcs11 smartcards
Date: Fri, 30 Apr 2021 01:42:47 +0000
Message-ID: <68780.rc623530254@nixpkgs.nixlore.dev>
In-Reply-To: <68780.patch.8229967cdca2@nixpkgs.nixlore.dev>
References: <68780@nixpkgs.nixlore.dev> <68780.patch.8229967cdca2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68780#discussion_r623530254
X-GitHub-Login: SuperSandro2000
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

```suggestion
```

we don't need this. libp11 cannot be null.
