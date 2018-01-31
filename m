From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] home-assistant: init at 0.62.1
Date: Wed, 31 Jan 2018 09:27:45 +0000
Message-ID: <34188.rc164995047@nixpkgs.nixlore.dev>
In-Reply-To: <34188.rc164333056@nixpkgs.nixlore.dev>
References: <34188@nixpkgs.nixlore.dev> <34188.rc164333056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34188#discussion_r164995047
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

> I thought you wanted to put configDir inside /tmp. 

If home-assistant needs to persist data, it should do so under /var/lib as you already default it to.

> Then it wouldn't make sense do delete /tmp at every restart. :)

Well, technically PrivateTmp doesn't delete - it simply mounts a new directory every time it runs. But the effect is the same.

> With the current restrictions in place, does PrivateTmp have an additional benefit? It could even hinder some use cases, e.g. a certain file sensor.

If you need to access hass's /tmp from the outside, then it will not work. In terms of benefits, it's all about creating a clean, consistent environment in which to run to minimize the risk of something from the outside messing with it or broken/malicious code messing with things outside.
