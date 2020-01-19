From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages/ssb-room: init at 1.1.2
Date: Sun, 19 Jan 2020 17:58:45 +0000
Message-ID: <78037.rc368311008@nixpkgs.nixlore.dev>
In-Reply-To: <78037.patch.28e98f29f447@nixpkgs.nixlore.dev>
References: <78037@nixpkgs.nixlore.dev> <78037.patch.28e98f29f447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78037#discussion_r368311008
X-GitHub-Login: asymmetric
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

Nor this.
