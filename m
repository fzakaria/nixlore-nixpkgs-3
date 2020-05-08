From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add libgccjit
Date: Fri, 08 May 2020 02:47:41 +0000
Message-ID: <87157.rc421906010@nixpkgs.nixlore.dev>
In-Reply-To: <87157.patch.fe1955588a5a@nixpkgs.nixlore.dev>
References: <87157@nixpkgs.nixlore.dev> <87157.patch.fe1955588a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87157#discussion_r421906010
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/9/default.nix b/pkgs/development/compilers/gcc/9/default.nix
> @@ -100,10 +101,10 @@ stdenv.mkDerivation ({
> [...]
>  
>      substituteInPlace libgcc/config/t-slibgcc-darwin \
> -      --replace "-install_name @shlib_slibdir@/\$(SHLIB_INSTALL_NAME)" "-install_name $lib/lib/\$(SHLIB_INSTALL_NAME)"
> +      --replace "-install_name @shlib_slibdir@/\$(SHLIB_INSTALL_NAME)" "-install_name ''${!outputLib}/lib/\$(SHLIB_INSTALL_NAME)"
>  
>      substituteInPlace libgfortran/configure \
> -      --replace "-install_name \\\$rpath/\\\$soname" "-install_name $lib/lib/\\\$soname"
> +      --replace "-install_name \\\$rpath/\\\$soname" "-install_name ''${!outputLib}/lib/\\\$soname"

Aha, this trick of using `${!outputLib}` to do indirect bash referencing to the output lib var that may either exist or just forward to `$out` was the trick I was missing when I was hacking at this.  Pretty neat!
