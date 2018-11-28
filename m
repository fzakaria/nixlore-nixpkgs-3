From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] (18.09) postgresql: Enable systemd integration for 9.6+
Date: Wed, 28 Nov 2018 16:34:20 +0000
Message-ID: <51137.rc237163257@nixpkgs.nixlore.dev>
In-Reply-To: <51137.patch.91dd7031c005@nixpkgs.nixlore.dev>
References: <51137@nixpkgs.nixlore.dev> <51137.patch.91dd7031c005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51137#discussion_r237163257
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/default.nix b/pkgs/servers/sql/postgresql/default.nix
> @@ -1,10 +1,11 @@
> [...]
> +{ lib, stdenv, glibc, fetchurl, zlib, readline, libossp_uuid, openssl, libxml2, makeWrapper, tzdata, systemd }:
>  
>  let
>  
>    common = { version, sha256, psqlSchema }:
>     let atLeast = lib.versionAtLeast version; in stdenv.mkDerivation (rec {
>      name = "postgresql-${version}";
> +    inherit version;

Doesn't this cause a mass rebuild on all downstream-dependent `postgresql` packages (e.g. libpq clients)? I was pretty sure changing this on my own build causes a full rebuild since the 'version' attribute exists, though I can't remember exactly *why*.
