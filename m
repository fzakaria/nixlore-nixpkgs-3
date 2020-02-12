From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lumo 1.9.0 -> 1.10.1 plus darwin support
Date: Wed, 12 Feb 2020 07:03:09 +0000
Message-ID: <59414.rc378070016@nixpkgs.nixlore.dev>
In-Reply-To: <59414.patch.ad566721969e@nixpkgs.nixlore.dev>
References: <59414@nixpkgs.nixlore.dev> <59414.patch.ad566721969e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59414#discussion_r378070016
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -363,7 +354,7 @@ let
>  
>          npm ${forceOfflineFlag} --nodedir=${nodeSources} ${npmFlags} ${stdenv.lib.optionalString production "--production"} rebuild
>  
> -        if [ "''${dontNpmInstall-}" != "1" ]
> +        if [ "$dontNpmInstall" != "1" ]

This should stay!
