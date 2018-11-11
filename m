From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libredirect: Add support for Darwin
Date: Sun, 11 Nov 2018 23:27:46 +0000
Message-ID: <50246.rc232510085@nixpkgs.nixlore.dev>
In-Reply-To: <50246.rc232503415@nixpkgs.nixlore.dev>
References: <50246@nixpkgs.nixlore.dev> <50246.rc232503415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50246#discussion_r232510085
X-GitHub-Login: zimbatm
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

fixed in 9ef5235
