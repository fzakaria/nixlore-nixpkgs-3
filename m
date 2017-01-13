From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make cross-compiling with the crossSystem argument work (v2)
Date: Fri, 13 Jan 2017 03:45:03 +0000
Message-ID: <21388.rc95933514@nixpkgs.nixlore.dev>
In-Reply-To: <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
References: <21388@nixpkgs.nixlore.dev> <21388.patch.3d3836bde367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21388#discussion_r95933514
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -8081,14 +8092,17 @@ in
> [...]
> -      else libiconvReal)
> -    else if stdenv.isGlibc then glibcIconv stdenv.cc.libc
> -    else if stdenv.isDarwin then darwin.libiconv
> -    else libiconvReal;
> +  # standalone libiconv, just in case you want it.
> +  libiconv =
> +    let
> +      nativeDrv = if stdenv.isGlibc then stdenv.cc.libc

Please use `glibcIconv` to strip unneeded
