From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nodePackages.dat :init at 13.13.1
Date: Tue, 17 Dec 2019 21:55:38 +0000
Message-ID: <75832.rc359049838@nixpkgs.nixlore.dev>
In-Reply-To: <75832.patch.7335a65f4e16@nixpkgs.nixlore.dev>
References: <75832@nixpkgs.nixlore.dev> <75832.patch.7335a65f4e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75832#discussion_r359049838
X-GitHub-Login: lilyball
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

This will produce an error if `$dontNpmInstall` is unset and `set -u` is enabled (which I think it is by default for stdenv packages, not sure about node packages).
