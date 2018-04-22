From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 05:15:39 +0000
Message-ID: <39304.rc183225757@nixpkgs.nixlore.dev>
In-Reply-To: <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.patch.e4a6e320bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183225757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -5,7 +5,9 @@ with lib;
>  let
>    cfg = config.services.home-assistant;
>  
> -  configFile = pkgs.writeText "configuration.yaml" (builtins.toJSON cfg.config);
> +  configFile = pkgs.writeText "configuration.json" (builtins.toJSON (if cfg.applyDefaultConfiguration
> +    then (lib.recursiveUpdate defaultConfig (if (isNull cfg.config) then {} else cfg.config))
> +    else cfg.config));

You can just do
```
configFile = if cg.config == null then null else ...
```
as `configFile` is not needed in the former case.
