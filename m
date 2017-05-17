From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: dataDir backwards compatibility, fix dataDir existance detection
Date: Wed, 17 May 2017 20:18:06 +0000
Message-ID: <25782.rc117099886@nixpkgs.nixlore.dev>
In-Reply-To: <25782.rc117073778@nixpkgs.nixlore.dev>
References: <25782@nixpkgs.nixlore.dev> <25782.rc117073778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25782#discussion_r117099886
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

Yeah. I forgot the `cfg.dataDir` again. You are perfectly right.

Let's put it in the release notes. I don't think that any reason justifies adding more unnecessary complexity. IPFS is alpha software, so the NixOS module should be alpha as well. KISS :kiss:
