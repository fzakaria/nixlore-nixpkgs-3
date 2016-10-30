From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services: Add Interplanetary File System service
Date: Sun, 30 Oct 2016 21:12:00 +0000
Message-ID: <20004.rc85669402@nixpkgs.nixlore.dev>
In-Reply-To: <20004.patch.fc5cc8515e39@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev> <20004.patch.fc5cc8515e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004#discussion_r85669402
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -0,0 +1,118 @@
> [...]
> +  inherit (pkgs) ipfs;
> +
> +  cfg = config.services.ipfs;
> +
> +
> +  ipfsFlags = ''${if cfg.autoMigrate then "--migrate" else ""}
> +                ${if cfg.enableGC    then "--enable-gc" else ""}
> +                ${toString cfg.extraFlags}'';

Does not this add newlines to `ipfsFlags`, which breaks the service below?
`${optionalString cfg.autoMigrate "--migrate"}` could be used here.
