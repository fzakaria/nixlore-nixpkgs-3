From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Wed, 10 Apr 2019 17:20:16 +0000
Message-ID: <48140.rc274071193@nixpkgs.nixlore.dev>
In-Reply-To: <48140.rc224704193@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.rc224704193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r274071193
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/guacamole.nix b/nixos/modules/services/web-apps/guacamole.nix
> @@ -0,0 +1,138 @@
> +{ config, pkgs, lib, ... }:
> +
> +with lib;
> +
> +let
> +  cfg = config.services.guacamole;
> +  uid = 54201;
> +  gid = 54201;

This is actually not needed, NixOS will automatically select a free uid/gid if you don't give it one at all
