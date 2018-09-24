From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 13:22:32 +0000
Message-ID: <47159.rc219832633@nixpkgs.nixlore.dev>
In-Reply-To: <47159.rc219700475@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.rc219700475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219832633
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

Uff, I need to investigate.

Other thing: The `nextcloud-setup` script is idempotent, and seems to be executed on each boot - so we should check with occ if nextcloud is already installed, and skip the installation in that case.
