From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Wed, 17 Apr 2019 10:23:57 +0000
Message-ID: <58834.rc276174758@nixpkgs.nixlore.dev>
In-Reply-To: <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.patch.e3690077c515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r276174758
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,42 @@
> [...]
> +    "-DWITH_LZ4=1"
> +    "-DWITH_SNAPPY=1"
> +    "-DWITH_ZLIB=0"
> +    "-DWITH_ZSTD=1"
> +    (lib.optional
> +        (stdenv.hostPlatform.system == "i686-linux"
> +         || stdenv.hostPlatform.system == "x86_64-linux")
> +        "-DFORCE_SSE42=1")

Could this break somewhere?
