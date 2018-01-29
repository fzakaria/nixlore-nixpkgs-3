From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Mon, 29 Jan 2018 04:05:07 +0000
Message-ID: <34188.rc164333056@nixpkgs.nixlore.dev>
In-Reply-To: <34188.patch.bacbc48cfe7d@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.patch.bacbc48cfe7d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164333056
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

Instead of setting ```PermissionsStartOnly``` and then having to manually ```mkdir``` and ```chown``` the directory, you could use one of the following options:

a) A ```tmpfiles.d``` fragment via ```systemd.tmpfiles.rules```
b) Set it as the home directory for the user and then have it created together with the user

While there is of course nothing technically wrong about your approach it's just nicer to use the declarative tools we have available.

And thanks for packaging this!!!
