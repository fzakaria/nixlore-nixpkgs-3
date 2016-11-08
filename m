From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdal: Activate darwin build - Fixes #18194
Date: Tue, 08 Nov 2016 08:52:13 +0000
Message-ID: <20242.rc86945611@nixpkgs.nixlore.dev>
In-Reply-To: <20242.rc86942933@nixpkgs.nixlore.dev>
References: <20242@nixpkgs.nixlore.dev> <20242.rc86942933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20242#discussion_r86945611
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
> @@ -20,14 +20,13 @@ composableDerivation.composableDerivation {} (fixed: rec {
> [...]
> -  preConfigure = "export CFLAGS=-O0 CXXFLAGS=-O0; unset CC CXX";
> +  preConfigure = "unset CC CXX";
>  
>    configureFlags = [
>      "--with-jpeg=${libjpeg.dev}"
>      "--with-libtiff=${libtiff.dev}" # optional (without largetiff support)
> -    "--with-libpng=${libpng.dev}"   # optional
> +    "--with-png=${libpng.dev}"      # optional

I actually added the whitespace to re-align the "# optional" comment.
