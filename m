From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 13:01:51 +0000
Message-ID: <39304.rc183235977@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183225723@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183225723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183235977
X-GitHub-Login: peterhoeg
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

That means that the user is asking to apply the default configuration but it doesn't actually do anything unless config is set. That seems less obvious. Or are you concerned about people having their manually created configuration.yaml overwritten?
