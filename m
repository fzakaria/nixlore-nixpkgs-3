From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rocksdb: Build with MinGW for 19.09
Date: Sat, 23 Nov 2019 17:44:15 +0000
Message-ID: <73980.rc349882065@nixpkgs.nixlore.dev>
In-Reply-To: <73980.patch.069e9fd44928@nixpkgs.nixlore.dev>
References: <73980@nixpkgs.nixlore.dev> <73980.patch.069e9fd44928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73980#discussion_r349882065
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -1,19 +1,42 @@
> [...]
> +, bzip2, lz4, snappy, zlib, zstd
> +, enableLite ? false
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "rocksdb";
> -  version = "6.2.2";
> +  version = "6.2.4";

I think a patch release like this is fine for stable? Also, very little changed in practice.
