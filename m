From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Sun, 23 Sep 2018 14:21:35 +0000
Message-ID: <47159.rc219700475@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219700475
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,411 @@
> [...]
> +            mkdir -p ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps
> +            ln -sf ${overrideConfig} ${cfg.home}/config/override.config.php
> +
> +            # Do not create autoconfig if already installed
> +            [ -e ${cfg.home}/config/config.php ] && exit 0
> +
> +            ln -sf ${autoConfig} ${cfg.home}/config/autoconfig.php
> +            chown -R nextcloud:nginx ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps

The initial request currently does the whole nextcloud installation. This ran into timeouts:

```
nextcloud# [  140.665158] nginx[690]: 2018/09/23 13:55:18 [error] 691#691: *1 upstream timed out (110: Connection timed out) while reading response header from upstream, client: 192.168.1.1, server: nextcloud, request: "GET /login HTTP/1.1", upstream: "fastcgi://unix:/run/phpfpm/nextcloud", host: "nextcloud"
```

It might help to run the [nextcloud installation via nextcloud-occ](https://docs.nextcloud.com/server/14/admin_manual/configuration_server/occ_command.html#command-line-installation) inside this `nextcloud-setup` unit - On the first HTTP request, everything will be setup already.
