From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Sat, 23 Nov 2019 18:37:02 +0000
Message-ID: <73316.rc349884149@nixpkgs.nixlore.dev>
In-Reply-To: <73316.rc346000585@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev> <73316.rc346000585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#discussion_r349884149
X-GitHub-Login: Ericson2314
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

I think my thing with the TODO is fine for now.
