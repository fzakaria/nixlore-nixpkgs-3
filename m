From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Sun, 18 Aug 2019 19:12:39 +0000
Message-ID: <66534.rc314998456@nixpkgs.nixlore.dev>
In-Reply-To: <66534.r276291837@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.r276291837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r314998456
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/rivalcfg.nix b/nixos/modules/programs/rivalcfg.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  config = mkIf cfg.enable {
> +    environment = {
> +      systemPackages = with pkgs; [ rivalcfg ];
> +    };
> +
> +    users.extraGroups.mouse.gid = config.ids.gids.mouse;
> +    services.udev.extraRules = fileContents "${pkgs.rivalcfg}/share/rivalcfg/99-steelseries-rival.rules";

This is no good, this requires IFD to evaluate, you should use `udev.packages` or so instead
