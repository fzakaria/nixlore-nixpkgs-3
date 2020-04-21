From: "Geod24" <Geod24@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dmd: 2.085.1 -> 2.091.1
Date: Tue, 21 Apr 2020 14:24:29 +0000
Message-ID: <82694.rc412231202@nixpkgs.nixlore.dev>
In-Reply-To: <82694.rc411447647@nixpkgs.nixlore.dev>
References: <82694@nixpkgs.nixlore.dev> <82694.rc411447647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82694#discussion_r412231202
X-GitHub-Login: Geod24
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -64,10 +64,13 @@ stdenv.mkDerivation rec {
>        patchShebangs .
>    '';
>  
> -  postPatch = stdenv.lib.optionalString stdenv.hostPlatform.isLinux ''
> +  postPatch = ''
> +    # Fix runnable/extra-files/cpp11.cpp:2:10: fatal error: 'cstddef' file not found
> +    substituteInPlace dmd/test/runnable/cpp11.d --replace " -std=c++11" " -std=c++11 -x c++"

I already had to fix this test when packaging for Musl: https://github.com/dlang/dmd/commit/f5cf08e3af5dbb6679f4c7d826e1b0c1d00420fd

But I think the *proper* test would be to write a wrapper script that checks what arguments are passed to it [and pass that to DMD via `CC`](https://github.com/dlang/dmd/blob/c6ab9c400f54704a1287facc2de03d7a10c10e33/src/dmd/link.d#L461).

@lionello do you feel like an upstream PR ? If you do it I'll review/merge it ;)
