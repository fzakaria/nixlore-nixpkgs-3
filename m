From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.webpack-dev-server: init at 3.10.3
Date: Tue, 18 Feb 2020 13:36:53 +0000
Message-ID: <80373.rc380674810@nixpkgs.nixlore.dev>
In-Reply-To: <80373.rc380611829@nixpkgs.nixlore.dev>
References: <80373@nixpkgs.nixlore.dev> <80373.rc380611829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80373#discussion_r380674810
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

How would that work? For patches against node2nix it's better to ask its maintainer.
