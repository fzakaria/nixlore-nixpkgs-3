From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hapistrano: fix broken package
Date: Thu, 07 Nov 2019 21:17:38 +0000
Message-ID: <72988.rc343879057@nixpkgs.nixlore.dev>
In-Reply-To: <72988.rc343864187@nixpkgs.nixlore.dev>
References: <72988@nixpkgs.nixlore.dev> <72988.rc343864187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72988#discussion_r343879057
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
> @@ -500,8 +500,8 @@ self: super: builtins.intersectAttrs super {
>    # requires autotools to build
>    secp256k1 = addBuildTools super.secp256k1 [ pkgs.buildPackages.autoconf pkgs.buildPackages.automake pkgs.buildPackages.libtool ];
>  
> -  # tests require git
> -  hapistrano = addBuildTool super.hapistrano pkgs.buildPackages.git;
> +  # tests require git and zsh
> +  hapistrano = addBuildTool super.hapistrano [ pkgs.buildPackages.git pkgs.buildPackages.zsh ];

> what is the functional difference between addBuildTool and addBuildTools

`addBuildTool` is for adding a single build tool, while `addBuildTools` is for adding a list of multiple build tools.

You may have noticed that they both seem to work in this case, but that is only because `stdenv.mkDerivation` intelligently handles lists when put into `buildTools`.  (If you read through the code, you should be able to see how using `addBuildTools` and `addBuildTool` eventually adds the derivations you've specified to `buildTools` in `pkgs/development/haskell-modules/generic-builder.nix`, which is using `stdenv.mkDerivation` under the hood).

However, we don't want to rely on this functionality.  It is possible that in a refactor of `pkgs/development/haskell-modules/generic-builder.nix`, this stops working.
