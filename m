From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sat, 03 Jun 2017 14:06:51 +0000
Message-ID: <20271.rc119987187@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.d445fcbd9914@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.d445fcbd9914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119987187
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/slim.nix b/nixos/modules/services/x11/display-managers/slim.nix
> @@ -45,13 +45,19 @@ in
> [...]
> -        default = config.services.xserver.enable;
> +      enabled = mkOption {
> +        type     = types.bool;
> +        internal = true;
> +        default  = dmcfg.select == "slim";
>          description = ''
> -          Whether to enable SLiM as the display manager.
> +          Option to abstract slim usage.

nit: SLiM, not slim. ( https://wiki.archlinux.org/index.php/SLiM )
