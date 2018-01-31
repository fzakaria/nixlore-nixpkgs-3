From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Wed, 31 Jan 2018 06:23:47 +0000
Message-ID: <34188.rc164961590@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc164333056@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc164333056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164961590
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

I thought you wanted to put `configDir` inside `/tmp`. Then it wouldn't make sense do delete `/tmp` at every restart. :)
With the current restrictions in place, does `PrivateTmp` have an additional benefit? It could even hinder some use cases, e.g. a certain [file sensor](https://home-assistant.io/components/sensor.file/).
