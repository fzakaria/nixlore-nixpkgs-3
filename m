From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] services: Add Interplanetary File System service
Date: Mon, 31 Oct 2016 15:55:20 +0000
Message-ID: <20004.rc85769457@nixpkgs.nixlore.dev>
In-Reply-To: <20004.rc85669402@nixpkgs.nixlore.dev>
References: <20004@nixpkgs.nixlore.dev> <20004.rc85669402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20004#discussion_r85769457
X-GitHub-Login: mguentner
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

I just removed the newlines inside the string. Once more options for `ipfs` arise (like listeners, custom config etc.) `ipfsFlags` need to be refactored anyway.
