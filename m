From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Wed, 17 May 2017 19:06:31 +0000
Message-ID: <25782.rc117085303@nixpkgs.nixlore.dev>
In-Reply-To: <25782.rc117073778@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.rc117073778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117085303
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -9,7 +9,10 @@ let
>  
>    ipfsFlags = ''${if cfg.autoMigrate then "--migrate" else ""} ${if cfg.enableGC then "--enable-gc" else ""} ${toString cfg.extraFlags}'';
>  
> -  pathEnv = { IPFS_PATH = cfg.dataDir; };
> +  # Before Version 17.09, ipfs would always use "/var/lib/ipfs/.ipfs" as it's dataDir
> +  defaultDataDir = if versionAtLeast config.system.stateVersion "17.09" then
> +    "/var/lib/ipfs" else
> +    "/var/lib/ipfs/.ipfs";

@mguentner  Shouldn't `stateVersion` generally stay the same? If the user decides to change it they'll have to look through what breaks themselves, because I think NixOS doesn't need to provide any stability guarantees with stateful data beyond this option. Also it's just the default, if the user sets it explicitly later they'll have to move it themselves. I think that's really the intended way of using `stateVersion`, citing from the description of the option:

> Every once in a while, a new NixOS release may change configuration defaults in a way incompatible with stateful data. [...] To prevent such breakage, you can set the value of this option to the NixOS release with which you want to be compatible. [...]
