From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.clubhouse-cli: init at 2.1.0
Date: Tue, 14 Jan 2020 22:56:39 +0000
Message-ID: <77705.rc366616777@nixpkgs.nixlore.dev>
In-Reply-To: <77705.patch.73ce5f44f2f1@nixpkgs.nixlore.dev>
References: <77705@nixpkgs.nixlore.dev> <77705.patch.73ce5f44f2f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77705#discussion_r366616777
X-GitHub-Login: tobim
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

This change was done by the script. I'm not sure this is OK.
