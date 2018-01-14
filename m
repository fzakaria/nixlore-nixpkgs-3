From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Sun, 14 Jan 2018 02:18:12 +0000
Message-ID: <33478.rc161385919@nixpkgs.nixlore.dev>
In-Reply-To: <33478.rc161385901@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev> <33478.rc161385901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#discussion_r161385919
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bc/default.nix b/pkgs/tools/misc/bc/default.nix
> @@ -9,9 +9,17 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [flex readline ed texinfo];
> +  # As of 1.07 cross-compilation is quite complicated as the build system wants
> +  # to build a code generator, bc/fbc, on the build machine.
> +  patches = [ ./cross-bc.patch ];
> +  nativeBuildInputs = [autoreconfHook flex ed.out texinfo] ++
> +    stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
> +    [buildPackages.stdenv.cc buildPackages.readline.out buildPackages.ncurses.out];

The other two can be made unconditional too, based on the env vars below. Maybe add a comment saying for cross too since people might be confused without the conditional and remove it.
