From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/knot: add keyFiles option
Date: Sat, 08 Feb 2020 13:00:55 +0000
Message-ID: <79266.rc376708852@nixpkgs.nixlore.dev>
In-Reply-To: <79266.rc376701741@nixpkgs.nixlore.dev>
References: <79266@nixpkgs.nixlore.dev> <79266.rc376701741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79266#discussion_r376708852
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/knot.nix b/nixos/modules/services/networking/knot.nix
> @@ -5,14 +5,16 @@ with lib;
>  let
>    cfg = config.services.knot;
>  
> -  configFile = pkgs.writeText "knot.conf" cfg.extraConfig;
> -  socketFile = "/run/knot/knot.sock";
> +  configFile = pkgs.writeTextFile {

Have you seen [this thread](https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-470740544)?  If a few people tries this out in practice, I suppose we could make it available as another optional attribute.
