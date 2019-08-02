From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: 2.79b -> 2.80
Date: Fri, 02 Aug 2019 11:00:06 +0000
Message-ID: <65606.rc310083584@nixpkgs.nixlore.dev>
In-Reply-To: <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
References: <65606@nixpkgs.nixlore.dev> <65606.patch.67209e1b20ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65606#discussion_r310083584
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17227,8 +17227,10 @@ in
> [...]
>  
>    blender = callPackage  ../applications/misc/blender {
> -    pythonPackages = python35Packages;
> -    stdenv = gcc6Stdenv;
> +    # https://developer.blender.org/diffusion/B/browse/master/build_files/build_environment/cmake/versions.cmake;v2.80$146
> +    pythonPackages = python37Packages;
> +    # https://wiki.blender.org/wiki/Building_Blender#Compiler_Versions
> +    stdenv = gcc7Stdenv;

Since Python 3.7 and GCC 7 are the default these lines can be removed.
