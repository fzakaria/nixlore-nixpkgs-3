From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyarrow
Date: Sun, 25 Feb 2018 23:08:55 +0000
Message-ID: <35589.rc170472075@nixpkgs.nixlore.dev>
In-Reply-To: <35589.patch.88c103f74fda@nixpkgs.nixlore.dev>
References: <35589@nixpkgs.nixlore.dev> <35589.patch.88c103f74fda@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35589#discussion_r170472075
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/thrift/default.nix b/pkgs/development/libraries/thrift/default.nix
> @@ -17,16 +17,22 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DBUILD_TUTORIALS=OFF"
> +    "-DWITH_SHARED_LIB=ON"
> +  ] ++ stdenv.lib.optional withStatic [ "-DWITH_STATIC_LIB=ON" ];
> +
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
> -    boost zlib libevent openssl python bison flex twisted
> +    boost zlib libevent openssl python bison flex twisted cmake

`cmake` belongs into `nativeBuildInputs`
