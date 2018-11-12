From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Mon, 12 Nov 2018 08:35:23 +0000
Message-ID: <50246.rc232568233@nixpkgs.nixlore.dev>
In-Reply-To: <50246.rc232503415@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev> <50246.rc232503415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#discussion_r232568233
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/libredirect/default.nix b/pkgs/build-support/libredirect/default.nix
> @@ -5,15 +5,14 @@ stdenv.mkDerivation {
> [...]
> +    cc -Wall -std=c99 -O3 -shared libredirect.c -o libredirect.so -fPIC -ldl
> +  '';
>  
>    installPhase = "mkdir -p $out/lib; cp libredirect.so $out/lib";
>  
>    meta = {
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = stdenv.lib.platforms.linux ++ stdenv.lib.platforms.darwin;

Not all Unix systems have `LD_PRELOAD` or `DYLD_INSERT_LIBRARIES`, only those that use ELF (and well, Mach-O).
