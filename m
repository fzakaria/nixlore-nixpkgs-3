From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Thu, 14 Nov 2019 18:24:15 +0000
Message-ID: <73316.rc346473133@nixpkgs.nixlore.dev>
In-Reply-To: <73316.rc346000585@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev> <73316.rc346000585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#discussion_r346473133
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

So the way I think of it is that the libraries primarily should live in `lib`, so that you don't pick up extra exe dependencies in the wrong multiple outputs, but each exe needs it's dlls symlinked in its `bin` directory since there is no `RUNPATH` or `RPATH` by which it could find them.

`lib` is still the cannonical location, but the `bin` symlinks ensure the exes run.
