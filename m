From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 11:21:35 +0000
Message-ID: <67243.rc317354488@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc317353031@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc317353031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317354488
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,60 @@
> +{ config, pkgs, lib, ... }: with lib; let
> +  cfg = config.services.dynomite;
> +  configFile = pkgs.writeText "dynomite.yaml" "${cfg.config}";

One of the benefits here is that you could automatically connect to the local `redis` server and include the port.

`services.dynomite.settings.servers = [ "127.0.0.1:${config.services.redis.port}" ];`
