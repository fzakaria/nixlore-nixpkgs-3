From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages.purescript-psa: init at 0.7.3
Date: Sun, 01 Dec 2019 17:47:24 +0000
Message-ID: <74727.rc352361109@nixpkgs.nixlore.dev>
In-Reply-To: <74727@nixpkgs.nixlore.dev>
References: <74727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74727#discussion_r352361109
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
> @@ -363,7 +363,7 @@ let
>  
>          npm ${forceOfflineFlag} --nodedir=${nodeSources} ${npmFlags} ${stdenv.lib.optionalString production "--production"} rebuild
>  
> -        if [ "''${dontNpmInstall-}" != "1" ]

This reverts treewide patch: 2811b032d639684d3983282e9d10d89f37d161d5

node2nix should be patched to include that change to avoid generating that diff on each run.
