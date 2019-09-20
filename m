From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Fri, 20 Sep 2019 20:48:35 +0000
Message-ID: <67243.rc326797765@nixpkgs.nixlore.dev>
In-Reply-To: <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.patch.3ae55a270016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r326797765
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,62 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +let
> +  cfg = config.services.dynomite;
> +  local_redis = any (value: value == "127.0.0.1:${toString config.services.redis.port}:1") cfg.settings.dyn_o_mite.servers;
> +  configFile = pkgs.runCommand "dynomite.yaml" {} ''echo '${builtins.toJSON cfg.settings}' | ${pkgs.yq}/bin/yq -y . > $out'';

I don't think this should be needed, JSON is a subset of YAML, so any JSON file is valid YAML. If this is your workaround then you should make a comment in code explaining why this is necessary.
