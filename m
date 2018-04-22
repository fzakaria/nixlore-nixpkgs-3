From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 05:13:57 +0000
Message-ID: <39304.rc183225723@nixpkgs.nixlore.dev>
In-Reply-To: <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183225723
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

Let's not change behaviour for people with `cfg.config == null`, i.e. just use `cfg.config != null` in that line.
