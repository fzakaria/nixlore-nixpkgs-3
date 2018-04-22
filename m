From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 02:53:05 +0000
Message-ID: <39304.rc183224048@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183219044@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183219044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183224048
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -107,7 +118,9 @@ in {
>        after = [ "network.target" ];
>        preStart = lib.optionalString (cfg.config != null) ''
>          rm -f ${cfg.configDir}/configuration.yaml
> -        ln -s ${configFile} ${cfg.configDir}/configuration.yaml
> +        ${pkgs.remarshal}/bin/json2yaml \
> +          -i ${configFile} \
> +          -o ${cfg.configDir}/configuration.yaml

I thought a bit about that because as HA is adding additional configuration options to the web interface, it's likely that people would want to make some changes that way and then migrate it over to ```config```. If HA can write to the file, you can than diff it later to see what changed but maybe we just wait until that becomes an issue. Let's not change behaviour now - so I set it to ```400```.
