From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Fri, 19 May 2017 09:36:33 +0000
Message-ID: <25782.rc117442436@nixpkgs.nixlore.dev>
In-Reply-To: <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117442436
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -128,7 +128,7 @@ in
>          install -m 0755 -o ${cfg.user} -g ${cfg.group} -d ${cfg.dataDir}
>        '';
>        script =  ''
> -        if [[ ! -d ${cfg.dataDir}/config ]]; then
> +        if [[ ! -f ${cfg.dataDir}/config ]]; then

My bash knowledge isn't great, so I didn't notice this before, `config` is a file, not a directory
