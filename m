From: "magenbluten" <magenbluten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb: 5.11.3 -> 6.1.2
Date: Thu, 23 May 2019 20:03:44 +0000
Message-ID: <58834.rc287112404@nixpkgs.nixlore.dev>
In-Reply-To: <58834.rc286472976@nixpkgs.nixlore.dev>
References: <58834@nixpkgs.nixlore.dev> <58834.rc286472976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58834#discussion_r287112404
X-GitHub-Login: magenbluten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,86 +1,42 @@
> [...]
> +    "-DWITH_JEMALLOC=0"
> +    "-DWITH_JNI=0"
> +    "-DWITH_TESTS=0"
> +    "-DWITH_TOOLS=0"
> +    "-DWITH_BZ2=1"
> +    "-DWITH_LZ4=1"
> +    "-DWITH_SNAPPY=1"
> +    "-DWITH_ZLIB=0"

for some reason cmake could find zlib. didn't know how to fix it due to lack of time. but should be figured out why at some point. did work before v6.
