From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mariadb: 10.3.20 -> 10.3.22
Date: Sat, 22 Feb 2020 08:09:04 +0000
Message-ID: <79350.rc382896100@nixpkgs.nixlore.dev>
In-Reply-To: <79350.patch.982a23de945a@nixpkgs.nixlore.dev>
References: <79350@nixpkgs.nixlore.dev> <79350.patch.982a23de945a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79350#discussion_r382896100
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -1,7 +1,9 @@
>  { stdenv, fetchurl, fetchFromGitHub, cmake, pkgconfig, makeWrapper, ncurses, zlib, xz, lzo, lz4, bzip2, snappy
>  , libiconv, openssl, pcre, boost, judy, bison, libxml2, libkrb5, linux-pam, curl
> -, libaio, libevent, jemalloc, cracklib, systemd, numactl, perl
> +, libaio, libevent, jemalloc, cracklib, systemd, perl
>  , fixDarwinDylibNames, cctools, CoreServices, less
> +, withNUMA ? true, numactl

I would say that numa is common enough in the area where database servers are used that we don't even need to add an option for it. Just drop the `withNUMA` option until someone finds a good reason for not having it.
