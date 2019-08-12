From: "warmdarksea" <warmdarksea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivalcfg: init at 3.6.0
Date: Mon, 12 Aug 2019 20:42:15 +0000
Message-ID: <66534.rc313118933@nixpkgs.nixlore.dev>
In-Reply-To: <66534.rc313112847@nixpkgs.nixlore.dev>
References: <66534@nixpkgs.nixlore.dev> <66534.rc313112847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66534#discussion_r313118933
X-GitHub-Login: warmdarksea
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

Those rules are from a file in the project itself, modified so that it uses the mouse group instead of just chmodding the device nodes to 0666 because that seemed like a bad idea to me. I wasn't sure how to patch it and add it to the store though (it doesn't get installed by default), so I just hardcoded it.
