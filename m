From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Feature/mingw fixes
Date: Mon, 16 Jul 2018 22:20:37 +0000
Message-ID: <43559.rc202842982@nixpkgs.nixlore.dev>
In-Reply-To: <43559.patch.e699a26e7c65@nixpkgs.nixlore.dev>
References: <43559@nixpkgs.nixlore.dev> <43559.patch.e699a26e7c65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43559#discussion_r202842982
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.3.nix b/pkgs/development/compilers/ghc/8.4.3.nix
> @@ -133,9 +134,11 @@ stdenv.mkDerivation (rec {
> [...]
>      "--datadir=$doc/share/doc/ghc"
>      "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
> -  ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && ! enableIntegerSimple) [
> +  ] ++ (if (targetPlatform == hostPlatform && !enableIntegerSimple) then [
>      "--with-gmp-includes=${gmp.dev}/include" "--with-gmp-libraries=${gmp.out}/lib"
> -  ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
> +  ] else [
> +    "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"

This can just be 
```nix
stdenv.lib.optional (!enableIntegerSimple) [
   "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
]
```
`targetPackages` = `pkgs` on native.
