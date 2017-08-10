From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Thu, 10 Aug 2017 05:54:25 +0000
Message-ID: <27743.rc132368892@nixpkgs.nixlore.dev>
In-Reply-To: <27743.rc131926464@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.rc131926464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r132368892
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -1,44 +1,121 @@
> [...]
> +      substituteInPlace phobos/posix.mak \
> +          --replace "-soname=libcurl.so.4" "-soname=${curl.out}/lib/libcurl.so.4"
> +  ''
> +
> +    + stdenv.lib.optionalString stdenv.isDarwin ''
> +        # Allow to use "clang++", commented in Makefile
> +        substituteInPlace dmd/posix.mak \
> +            --replace g++ clang++ \

Done, thanks.
