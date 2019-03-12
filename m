From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Tue, 12 Mar 2019 15:25:22 +0000
Message-ID: <56922.rc264736210@nixpkgs.nixlore.dev>
In-Reply-To: <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev> <56922.patch.a978d3dcd2aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#discussion_r264736210
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.knot;
> +
> +  configFile = pkgs.writeText "knot.conf" cfg.extraConfig;
> +  socketFile = "/run/knot/knot.sock";

Nitpick: thanks to `DynamicUser = "yes";` there won't be anything else in `/run/knot`, I suspect, so we might just call it `"/run/knot.sock"`, though the less-standard location might not be worth this simplification.
