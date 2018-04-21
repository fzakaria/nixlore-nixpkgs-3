From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sat, 21 Apr 2018 20:53:34 +0000
Message-ID: <39304.rc183219044@nixpkgs.nixlore.dev>
In-Reply-To: <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183219044
X-GitHub-Login: dotlambda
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

This file can be written to by Home Assistant if it isn't a symbolic link. We'll probably want to `chmod` it.
