From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Thu, 17 Aug 2017 17:25:10 +0000
Message-ID: <27743.rc133776708@nixpkgs.nixlore.dev>
In-Reply-To: <27743.rc133746436@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.rc133746436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r133776708
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -47,9 +126,11 @@ stdenv.mkDerivation rec {
> [...]
>        cd ../phobos
>        mkdir $out/lib
> -      ${let bits = if stdenv.is64bit then "64" else "32";
> -            osname = if stdenv.isDarwin then "osx" else "linux"; in
> -      "cp generated/${osname}/release/${bits}/libphobos2.a $out/lib"
> +      ${
> +          let bits = builtins.toString stdenv.hostPlatform.parsed.cpu.bits;
> +          osname = if stdenv.isDarwin then "osx" else "linux";

Your second there is correct---if the expression evaluates to the same value, there is no rebuild. `stdenv.hostPlatform.parsed.kernel.name` evaluates to `"linux"` on Linux, so there is no change!

Thanks so much for these fixes, but don't forgot the `stdenv.hostPlatform.is*` change. `stdenv.is*` will be deprecated soon as it is ambiguous.
