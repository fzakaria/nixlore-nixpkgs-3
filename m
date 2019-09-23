From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Mon, 23 Sep 2019 10:43:09 +0000
Message-ID: <67243.rc327048227@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc326797765@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc326797765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r327048227
X-GitHub-Login: Scriptkiddi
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

JSON is a subset of YAML 1.2 not YAML 1.1 so no. This is a way to convert json to a valid yaml 1.1 file
