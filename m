From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Wed, 17 May 2017 18:14:13 +0000
Message-ID: <25782.rc117073881@nixpkgs.nixlore.dev>
In-Reply-To: <25782.rc116384255@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.rc116384255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117073881
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -117,16 +120,15 @@ in
> [...]
>          install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
>        '';
> -
> -      environment = pathEnv;
> -
>        script =  ''
> -        if [[ ! -d ${cfg.dataDir}/.ipfs ]]; then
> +        if [[ ! -d ${cfg.dataDir}/config ]]; then

Thanks for checking that!
