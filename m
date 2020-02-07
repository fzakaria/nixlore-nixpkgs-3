From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: update set
Date: Fri, 07 Feb 2020 09:55:44 +0000
Message-ID: <79410.rc376304792@nixpkgs.nixlore.dev>
In-Reply-To: <79410.rc376299414@nixpkgs.nixlore.dev>
References: <79410@nixpkgs.nixlore.dev> <79410.rc376299414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79410#discussion_r376304792
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -363,7 +363,7 @@ let
>  
>          npm ${forceOfflineFlag} --nodedir=${nodeSources} ${npmFlags} ${stdenv.lib.optionalString production "--production"} rebuild
>  
> -        if [ "''${dontNpmInstall-}" != "1" ]
> +        if [ "$dontNpmInstall" != "1" ]

https://github.com/svanderburg/node2nix/pull/174
