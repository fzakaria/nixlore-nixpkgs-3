From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Wed, 13 Nov 2019 21:04:42 +0000
Message-ID: <73316.rc346000585@nixpkgs.nixlore.dev>
In-Reply-To: <73316.patch.774e88cd86c2@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev> <73316.patch.774e88cd86c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#discussion_r346000585
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
> @@ -33,17 +34,27 @@ stdenv.mkDerivation rec {
> [...]
>      ;
>  
>    doCheck = false; # tests take a very long time
>    checkTarget = "test";
>  
> -  # TODO remove
> -  postInstall = stdenv.lib.optionalString (!enableStatic) "rm $out/lib/*.a";
> +  # TODO(@Ericson2314): Make resusable setup hook for this issue on Windows.

It looks like lz4 intentionally puts it in bindir. Perhaps the setup hook should instead add $out/bin to the `-L` lookups:

https://github.com/lz4/lz4/blob/49c20c498b80e70bae3ae604ef468921d79d2121/lib/Makefile#L182-L187
