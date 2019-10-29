From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 07:27:15 +0000
Message-ID: <72065.rc339922139@nixpkgs.nixlore.dev>
In-Reply-To: <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339922139
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -4,42 +4,41 @@ with lib;
>  
>  let
>    cfg = config.hardware.fancontrol;
> -  configFile = pkgs.writeText "fan.conf" cfg.config;
> -
> -in {
> +  configFile = pkgs.writeText "fancontrol" cfg.config;

Why not naming the file "fancontrol.conf"?
