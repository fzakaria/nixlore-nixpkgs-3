From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] displayManager, windowManager, desktopManager: use extensible option types
Date: Sat, 03 Jun 2017 11:39:12 +0000
Message-ID: <20271.rc119985081@nixpkgs.nixlore.dev>
In-Reply-To: <20271.patch.210a7d95bad7@nixpkgs.nixlore.dev>
References: <20271@nixpkgs.nixlore.dev> <20271.patch.210a7d95bad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20271#discussion_r119985081
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -205,6 +229,21 @@ in
>  
>      services.xserver.displayManager = {
>  
> +      select = mkOption {
> +        type = with types; nullOr (enum [ ]);
> +        default = defaultDisplayManager;

Do not used computed values as default values.
If you want to do so, use the config section with `mkDefault` property.

The reason we should avoid this is because the documentation capture the default value, and adding this here would cause the documentation to not only depend on the option declarations, but also to depends on the option definitions.

Doing so used to recompile the documentation locally instead of downloading it.  Today we use a work-around to avoid the recompilation, but this implies that we have to re-evaluate all NixOS modules a second time, which is far from ideal.
