From: "Scriptkiddi" <Scriptkiddi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dynomite: init at 0.6.15
Date: Sat, 24 Aug 2019 12:27:12 +0000
Message-ID: <67243.rc317356273@nixpkgs.nixlore.dev>
In-Reply-To: <67243.rc317353031@nixpkgs.nixlore.dev>
References: <67243@nixpkgs.nixlore.dev> <67243.rc317353031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67243#discussion_r317356273
X-GitHub-Login: Scriptkiddi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/cluster/dynomite.nix b/nixos/modules/services/cluster/dynomite.nix
> @@ -0,0 +1,60 @@
> +{ config, pkgs, lib, ... }: with lib; let
> +  cfg = config.services.dynomite;
> +  configFile = pkgs.writeText "dynomite.yaml" "${cfg.config}";

the tokens are pre shared secrets, should i move it some where else?
