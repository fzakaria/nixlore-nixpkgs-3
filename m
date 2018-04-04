From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocksdb_lite: Fix
Date: Wed, 04 Apr 2018 01:49:18 +0000
Message-ID: <38415.rc179008334@nixpkgs.nixlore.dev>
In-Reply-To: <38415.patch.336ef913394e@nixpkgs.nixlore.dev>
References: <38415@nixpkgs.nixlore.dev> <38415.patch.336ef913394e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38415#discussion_r179008334
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocksdb/default.nix b/pkgs/development/libraries/rocksdb/default.nix
> @@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
>      echo "BUILD CONFIGURATION FOR SANITY CHECKING"
>      cat make_config.mk
>      mkdir -pv $static/lib/
> -    mv -vi $out/lib/librocksdb.a $static/lib/
> +    mv -vi $out/lib/${LIBNAME}.a $static/lib/

The problem was that with `enableLite`, the library was called `librocksdb_lite.a` and not `librocksdb.a`, so the `mv` failed.
