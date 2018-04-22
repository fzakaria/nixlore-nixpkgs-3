From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 13:02:18 +0000
Message-ID: <39304.rc183235988@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183225764@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183225764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183235988
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -105,20 +130,21 @@ in {
> [...]
> -      preStart = lib.optionalString (cfg.config != null) ''
> -        rm -f ${cfg.configDir}/configuration.yaml
> -        ln -s ${configFile} ${cfg.configDir}/configuration.yaml
> +      preStart = lib.optionalString (cfg.applyDefaultConfiguration || cfg.config != null) ''
> +        config=${cfg.configDir}/configuration.yaml
> +        rm -f $config
> +        ${pkgs.remarshal}/bin/json2yaml -i ${configFile} -o $config
> +        chmod 400 $config

Fair point.
