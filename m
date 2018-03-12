From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conan: Fix build
Date: Mon, 12 Mar 2018 23:27:16 +0000
Message-ID: <36806.rc173977756@nixpkgs.nixlore.dev>
In-Reply-To: <36806@nixpkgs.nixlore.dev>
References: <36806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36806#discussion_r173977756
X-GitHub-Login: fpletz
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

Why is this change to gcc6 necessary?
