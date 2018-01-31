From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Wed, 31 Jan 2018 01:44:10 +0000
Message-ID: <34188.rc164933805@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc164333056@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc164333056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164933805
X-GitHub-Login: peterhoeg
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

The module looks very nice - and well done on the tests!!

Couple of smaller issues:

1. Please set ```serviceConfig.Restart = "on-failure";``` as we probably want it to restart if it crashes.

2. Have you looked at all at locking down the service even further with ```ProtectSystem```, ```PrivateTmp```, ```ReadOnlyDirectories``` and so on?
