From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 22:50:09 +0000
Message-ID: <39304.rc183254506@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183225723@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183225723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183254506
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -105,20 +130,21 @@ in {
>      systemd.services.home-assistant = {
>        description = "Home Assistant";
>        after = [ "network.target" ];
> -      preStart = lib.optionalString (cfg.config != null) ''
> -        rm -f ${cfg.configDir}/configuration.yaml
> -        ln -s ${configFile} ${cfg.configDir}/configuration.yaml
> +      preStart = lib.optionalString (cfg.applyDefaultConfiguration || cfg.config != null) ''

Since the default for `applyDefaultConfiguration` (which could be shortened to `applyDefaultConfig`) is `true`, the user is not really asking for it.
I'm especially thinking about users currently running Home Assistant and not using the `config` option. They would indeed have their config overwritten when updating their system.
We could
- set the default for `applyDefaultConfig` to `false` or
- leave it `true`, change above line to only use `cfg.config == null` and maybe document that `applyDefaultConfig` only has an effect if `config != null`.
