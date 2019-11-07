From: "cptrodolfox" <cptrodolfox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hapistrano: fix broken package
Date: Thu, 07 Nov 2019 21:06:43 +0000
Message-ID: <72988.rc343874490@nixpkgs.nixlore.dev>
In-Reply-To: <72988.rc343864187@nixpkgs.nixlore.dev>
References: <72988@nixpkgs.nixlore.dev> <72988.rc343864187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72988#discussion_r343874490
X-GitHub-Login: cptrodolfox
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

Hi @cdepillabout, thank you for the review. I have committed the requested changes. Only one question what is the functional difference between addBuildTool and addBuildTools?
