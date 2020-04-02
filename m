From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mariadb: update build configuration.
Date: Thu, 02 Apr 2020 08:32:20 +0000
Message-ID: <84087.rc402140654@nixpkgs.nixlore.dev>
In-Reply-To: <84087.patch.5abc729dd6f7@nixpkgs.nixlore.dev>
References: <84087@nixpkgs.nixlore.dev> <84087.patch.5abc729dd6f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84087#discussion_r402140654
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
> @@ -1,9 +1,12 @@
> [...]
>  , libiconv, openssl, pcre, boost, judy, bison, libxml2, libkrb5, linux-pam, curl
>  , libaio, libevent, jemalloc, cracklib, systemd, perl
> +, bzip2, lz4, lzo, snappy, xz, zlib, zstd
>  , fixDarwinDylibNames, cctools, CoreServices, less
>  , numactl # NUMA Support
>  , withStorageMroonga ? true, kytea, msgpack, zeromq
> +, withStorageRocks ? true
> +, withStorageToku ? true, jemalloc450

please move jemalloc450 in a separate line after `numactl`.
