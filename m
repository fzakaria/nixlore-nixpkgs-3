From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Wed, 04 Mar 2020 20:05:57 +0000
Message-ID: <58606.rc387905263@nixpkgs.nixlore.dev>
In-Reply-To: <58606.rc387448524@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev> <58606.rc387448524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#discussion_r387905263
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/7/default.nix b/pkgs/development/compilers/gcc/7/default.nix
> @@ -152,6 +152,9 @@ stdenv.mkDerivation ({
>  
>    libc_dev = stdenv.cc.libc_dev;
>  
> +  # set this var to use in builder.sh
> +  target_triple = targetPlatform.config;

Alternatively you could just add `target_triple` to GCC 9 if that is easier.
