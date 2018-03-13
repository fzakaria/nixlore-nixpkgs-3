From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Tue, 13 Mar 2018 10:38:12 +0000
Message-ID: <36806.rc174082463@nixpkgs.nixlore.dev>
In-Reply-To: <36806.rc173977756@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev> <36806.rc173977756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#discussion_r174082463
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/6/default.nix b/pkgs/development/compilers/gcc/6/default.nix
> @@ -317,7 +317,9 @@ stdenv.mkDerivation ({
>  
>    NIX_LDFLAGS = stdenv.lib.optionalString  hostPlatform.isSunOS "-lm -ldl";
>  
> -  preConfigure = stdenv.lib.optionalString (hostPlatform.isSunOS && hostPlatform.is64bit) ''
> +  preConfigure = ''
> +    patchShebangs configure

Oh, its not. That was the fix for https://github.com/NixOS/nixpkgs/issues/36754 that I forgot to remove before commiting. Good catch.

I removed it and force pushed.
