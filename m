From: "Shados" <Shados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 08:13:32 +0000
Message-ID: <48140.rc224704193@nixpkgs.nixlore.dev>
In-Reply-To: <48140.patch.841351a19856@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev> <48140.patch.841351a19856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#discussion_r224704193
X-GitHub-Login: Shados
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

Rather than sticking with the arbitrarily-chosen free IDs I was using, you'll need to append a guacamole user and group to the ID lists in `<nixpkgs/nixos/modules/misc/ids.nix>`, then refer to those here like `config.ids.uids.guacamole`. This prevents UID/GID collisions on NixOS systems.
