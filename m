From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Feature/ghc gmp
Date: Wed, 18 Jul 2018 04:03:44 +0000
Message-ID: <43711.rc203245604@nixpkgs.nixlore.dev>
In-Reply-To: <43711.patch.c034dea090ca@nixpkgs.nixlore.dev>
References: <43711@nixpkgs.nixlore.dev> <43711.patch.c034dea090ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43711#discussion_r203245604
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/8.4.3.nix b/pkgs/development/compilers/ghc/8.4.3.nix
> @@ -149,9 +150,9 @@ stdenv.mkDerivation (rec {
> [...]
>      "--datadir=$doc/share/doc/ghc"
>      "--with-curses-includes=${ncurses.dev}/include" "--with-curses-libraries=${ncurses.out}/lib"
> -  ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && ! enableIntegerSimple) [
> -    "--with-gmp-includes=${gmp.dev}/include" "--with-gmp-libraries=${gmp.out}/lib"
> -  ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [
> +  ] ++ stdenv.lib.optional (targetPlatform == hostPlatform && !enableIntegerSimple) [
> +    "--with-gmp-includes=${targetPackages.gmp.dev}/include" "--with-gmp-libraries=${targetPackages.gmp.out}/lib"
> +  ]) ++ stdenv.lib.optional (targetPlatform == hostPlatform && hostPlatform.libc != "glibc" && !targetPlatform.isWindows) [

The extra ```)``` appears to be a typo
