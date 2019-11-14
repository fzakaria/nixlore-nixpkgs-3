From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rocksdb: Build with MinGW
Date: Thu, 14 Nov 2019 04:43:47 +0000
Message-ID: <73316.rc346125001@nixpkgs.nixlore.dev>
In-Reply-To: <73316.rc346000585@nixpkgs.nixlore.dev>
References: <73316@nixpkgs.nixlore.dev> <73316.rc346000585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73316#discussion_r346125001
X-GitHub-Login: angerman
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

This is something slightly awkward about windows, shared lirbaries (should) end up in `bin`. There are a few cases in nixpkgs as well I believe, where we specifically place shared libraries into `bin` for windows builds. That way (because the `bin` folders would end up on PATH, it usually just works on windows.

I keep traversing all dependencies, and collect `.dll`s from `lib` and `bin` and place them alongside the final executable, as that seems to be the most reliable way to build some form of distributable for windows.
