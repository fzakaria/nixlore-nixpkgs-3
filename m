From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 02:54:02 +0000
Message-ID: <39304.rc183224057@nixpkgs.nixlore.dev>
In-Reply-To: <39304.rc183219117@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev> <39304.rc183219117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#discussion_r183224057
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
> @@ -5,7 +5,7 @@ with lib;
>  let
>    cfg = config.services.home-assistant;
>  
> -  configFile = pkgs.writeText "configuration.yaml" (builtins.toJSON cfg.config);
> +  configFile = pkgs.writeText "configuration.json" (builtins.toJSON (lib.recursiveUpdate defaultConfig cfg.config));

Good catch - short answer: "I don't know" so now we check for it being null.
