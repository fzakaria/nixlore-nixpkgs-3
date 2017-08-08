From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updating, fixing and improving dmd
Date: Tue, 08 Aug 2017 14:22:24 +0000
Message-ID: <27743.rc131926464@nixpkgs.nixlore.dev>
In-Reply-To: <27743.patch.0842a451ef6d@nixpkgs.nixlore.dev>
References: <27743@nixpkgs.nixlore.dev> <27743.patch.0842a451ef6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27743#discussion_r131926464
X-GitHub-Login: Ericson2314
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

You can replace with `$(CXX)` everywhere.
