From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:45:13 +0000
Message-ID: <66534.rc313120148@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313112847@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313112847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313120148
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rivalcfg.nix b/nixos/modules/programs/rivalcfg.nix
> @@ -0,0 +1,86 @@
> [...]
> +  config = mkIf cfg.enable {
> +    environment = {
> +      systemPackages = with pkgs; [ rivalcfg ];
> +    };
> +
> +    users.extraGroups.mouse.gid = config.ids.gids.mouse;
> +    services.udev.extraRules = ''
> +      # SteelSeries Rival

you could use substituteAll or a regular patch to patch it and you could maybe add to postInstall to manually install it?
