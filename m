From: "barracuda156" <barracuda156@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing commands: gcov, gcc-ar, gcc-ranlib and others
Date: Wed, 04 Sep 2024 17:33:11 +0000
Message-ID: <86272.c2329626156@nixpkgs.nixlore.dev>
In-Reply-To: <86272@nixpkgs.nixlore.dev>
References: <86272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86272#issuecomment-2329626156
X-GitHub-Login: barracuda156
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After reading cc-wrapper/default.nix, I think perhaps something like this would fix my problem:
> 
> ```
> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> index 9851602179c..a2709bcb310 100644
> --- a/pkgs/build-support/cc-wrapper/default.nix
> +++ b/pkgs/build-support/cc-wrapper/default.nix
> @@ -209,6 +209,14 @@ stdenv.mkDerivation {
>  
>      + optionalString cc.langGo or false ''
>        wrap ${targetPrefix}gccgo ${./cc-wrapper.sh} $ccPath/${targetPrefix}gccgo
> +    ''
> +    + optionalString cc.isGNU or false ''
> +      ln -s ${targetPrefix}gcc-ar $out/bin/${targetPrefix}gcc-ar
> +      ln -s ${targetPrefix}gcc-nm $out/bin/${targetPrefix}gcc-nm
> +      ln -s ${targetPrefix}gcc-ranlib $out/bin/${targetPrefix}gcc-ranlib
> +      ln -s ${targetPrefix}gcov $out/bin/${targetPrefix}gcov
> +      ln -s ${targetPrefix}gcov-dump $out/bin/${targetPrefix}gcov-dump
> +      ln -s ${targetPrefix}gcov-tool $out/bin/${targetPrefix}gcov-tool
>      '';
>  
>    strictDeps = true;
> ```
> 
> Could somebody more familiar with cc-wrapper, comment if this is a reasonable approach?

What to do if these are not available at all, i.e. GCC has been installed that way?
