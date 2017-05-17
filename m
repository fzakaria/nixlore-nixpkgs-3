From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Wed, 17 May 2017 19:19:50 +0000
Message-ID: <25782.rc117087868@nixpkgs.nixlore.dev>
In-Reply-To: <25782.rc117073778@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.rc117073778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117087868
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

Ah I know what you mean now, but the script should be more like

    if [[ -d /var/lib/ipfs/.ipfs ]] then
      mv /var/lib/ipfs/.ipfs/* "${cfg.dataDir}"
      rmdir /var/lib/ipfs/.ipfs
    fi

Don't know where we would put this though, maybe when `cfg.enable == true`?

I think such a script wouldn't be too bad, could be run once at build time. Even if there aren't many users, I think it would be a shame to have it break when upgrading.
