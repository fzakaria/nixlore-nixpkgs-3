From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 22:29:13 +0000
Message-ID: <47159.rc220009047@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc219700475@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc219700475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r220009047
X-GitHub-Login: eqyiel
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

Seems like this is true: https://github.com/nextcloud/server/issues/8524

I don't know how to resolve this except to increase the gateway timeout, so I'll do that.
