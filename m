From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Sun, 14 May 2017 15:59:51 +0000
Message-ID: <25782.rc116384255@nixpkgs.nixlore.dev>
In-Reply-To: <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r116384255
X-GitHub-Login: infinisil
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

The standard IPFS implementation [does the same](https://github.com/ipfs/go-ipfs/blob/a6e96e6c99c4240427af6c3bd9a9ca1b4cea99b4/repo/fsrepo/fsrepo.go#L223-L232) (for now)
