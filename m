From: "eamsden" <eamsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] gcc: put target-specific libs in lib output
Date: Wed, 04 Mar 2020 16:43:52 +0000
Message-ID: <58606.rc387793413@nixpkgs.nixlore.dev>
In-Reply-To: <58606.rc387448524@nixpkgs.nixlore.dev>
References: <58606@nixpkgs.nixlore.dev> <58606.rc387448524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58606#discussion_r387793413
X-GitHub-Login: eamsden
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

Does this also need to be done for later gccs (8, 9) for this PR to apply to them?
