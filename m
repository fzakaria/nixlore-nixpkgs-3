From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clickhouse: 18.16.1 -> 19.6.2.11
Date: Sat, 25 May 2019 11:20:47 +0000
Message-ID: <61988.rc287559778@nixpkgs.nixlore.dev>
In-Reply-To: <61988.patch.efcaed45ce4e@nixpkgs.nixlore.dev>
References: <61988@nixpkgs.nixlore.dev> <61988.patch.efcaed45ce4e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61988#discussion_r287559778
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/clickhouse/default.nix b/pkgs/servers/clickhouse/default.nix
> @@ -1,25 +1,25 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ cmake libtool ninja ];
>    buildInputs = [
>      boost capnproto cctz clang-unwrapped double-conversion gperftools icu
>      libcpuid libxml2 lld llvm lz4 mysql.connector-c openssl poco re2 rdkafka
> -    readline sparsehash unixODBC zstd jemalloc
> +    readline sparsehash unixODBC zstd jemalloc brotli

Please also add `protobuf` and `xxHash`.
