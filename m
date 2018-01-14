From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bc: fix for cross
Date: Sun, 14 Jan 2018 02:14:17 +0000
Message-ID: <33478.rc161385891@nixpkgs.nixlore.dev>
In-Reply-To: <33478.patch.8b21391127ca@nixpkgs.nixlore.dev>
References: <33478@nixpkgs.nixlore.dev> <33478.patch.8b21391127ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33478#discussion_r161385891
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bc/default.nix b/pkgs/tools/misc/bc/default.nix
> @@ -9,9 +9,17 @@ stdenv.mkDerivation rec {
> [...]
> +    stdenv.lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform)
> +    [buildPackages.stdenv.cc buildPackages.readline.out buildPackages.ncurses.out];
> +  buildInputs = [readline];
>  
> -  doCheck = true;
> +  makeFlags = ''HOST_READLINE=${buildPackages.readline.out.outPath}/lib HOST_NCURSES=${buildPackages.ncurses.out.outPath}/lib'';
> +
> +  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;

Can still be true now.
