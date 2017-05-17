From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Wed, 17 May 2017 18:13:42 +0000
Message-ID: <25782.rc117073778@nixpkgs.nixlore.dev>
In-Reply-To: <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.patch.5bdc8a9a5301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117073778
X-GitHub-Login: mguentner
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

LGTM

However, that means that users need to rename the IPFS directory (manually) when upgrading.
We could also put a `[[ -d /var/lib/ipfs/.ipfs ]] && mv /var/lib/ipfs/.ipfs/* /var/lib/ipfs && rmdir /var/lib/ipfs/.ipfs` in the
ipfs-init service.
But given that IPFS is not used that much currently in the Nix community (I presume), we should keep that out (this just creates technical debt).
