From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lwan: use jemalloc (not just ignored buildInput), but not w/musl
Date: Mon, 18 Jan 2021 12:03:12 +0000
Message-ID: <79970.rc559518910@nixpkgs.nixlore.dev>
In-Reply-To: <79970.patch.e225f9188385@nixpkgs.nixlore.dev>
References: <79970@nixpkgs.nixlore.dev> <79970.patch.e225f9188385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79970#discussion_r559518910
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/lwan/default.nix b/pkgs/servers/http/lwan/default.nix
> @@ -1,4 +1,4 @@
> -{ stdenv, fetchFromGitHub, pkgconfig, zlib, cmake, jemalloc }:
> +{ stdenv, fetchFromGitHub, pkgconfig, zlib, cmake, enableJemalloc ? !stdenv.hostPlatform.isMusl, jemalloc ? null }:

```suggestion
{ stdenv, lib, fetchFromGitHub, pkg-config, zlib, cmake, enableJemalloc ? !stdenv.hostPlatform.isMusl, jemalloc }:
```
