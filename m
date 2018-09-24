From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Mon, 24 Sep 2018 14:41:05 +0000
Message-ID: <47159.rc219861976@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r219861976
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -0,0 +1,428 @@
> [...]
> +
> +            # Do not create autoconfig if already installed
> +            [ -e ${cfg.home}/config/config.php ] && exit 0
> +
> +            ln -sf ${autoConfig} ${cfg.home}/config/autoconfig.php
> +            chown -R nextcloud:nginx ${cfg.home}/config ${cfg.home}/data ${cfg.home}/store-apps
> +
> +            ${occ}/bin/nextcloud-occ maintenance:install

cool. This means migration is done automatically? Profit!
