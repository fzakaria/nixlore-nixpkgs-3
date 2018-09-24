From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 09:24:51 +0000
Message-ID: <47159.rc219774277@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219774277
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,411 @@
> [...]
> +            group = nginx
> +            pm = dynamic
> +            pm.max_children = 32
> +            pm.start_servers = 2
> +            pm.min_spare_servers = 2
> +            pm.max_spare_servers = 4
> +            env[NEXTCLOUD_CONFIG_DIR] = ${cfg.home}/config
> +            env[PATH] = /bin

This is where we should point to a combined path, like
`/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin`
