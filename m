From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages/ssb-room: init at 1.1.2
Date: Sun, 19 Jan 2020 18:22:10 +0000
Message-ID: <78037.rc368312184@nixpkgs.nixlore.dev>
In-Reply-To: <78037.rc368311008@nixpkgs.nixlore.dev>
References: <78037@nixpkgs.nixlore.dev> <78037.rc368311008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78037#discussion_r368312184
X-GitHub-Login: picnoir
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

This comes from a tree-wide change: https://github.com/NixOS/nixpkgs/commit/2811b032d639684d3983282e9d10d89f37d161d5

It is to be expected.

@Ericson2314, this file has been auto-generated, should we upstream that to https://github.com/svanderburg/node2nix/blob/master/nix/node-env.nix#L366 ?
