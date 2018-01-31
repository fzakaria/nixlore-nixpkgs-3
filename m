From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Wed, 31 Jan 2018 03:37:57 +0000
Message-ID: <34188.rc164946603@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc164333056@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc164333056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164946603
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -0,0 +1,91 @@
> [...]
> +        mkdir -p ${cfg.configDir}
> +        chown -R hass:hass ${cfg.configDir}
> +      '' + lib.optionalString (cfg.config != null) ''
> +        rm -f ${cfg.configDir}/configuration.yaml
> +        ln -s ${configFile} ${cfg.configDir}/configuration.yaml
> +      '';
> +      serviceConfig = {
> +        PermissionsStartOnly = true; # preStart must be run as root

1. ~Do we really want this?
I know Arch does it: https://aur.archlinux.org/cgit/aur.git/tree/home-assistant.service?h=home-assistant.
However, the official instructions don't have that: https://home-assistant.io/docs/autostart/systemd/.
What's the point of restarting if it fails? From my knowledge, home-assistant should only fail if there's something wrong with the config. Or do you have experience that suggests otherwise?~
After thinking about it again, I have implemented it. It doesn't harm but it's good to have, just in case.
2. `PrivateTmp` can't be used because hass stores information on state and history inside `configDir`. `ReadOnlyDIrectories` is not possible for the same reason.
I would however implement `ProtectSystem=strict` and `ReadWritePaths=${configDir}`. Do you think that's an adequate choice?
