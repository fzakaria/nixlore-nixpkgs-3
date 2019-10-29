From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 08:44:57 +0000
Message-ID: <72065.rc339947902@nixpkgs.nixlore.dev>
In-Reply-To: <72065.rc339922578@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.rc339922578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339947902
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -4,42 +4,41 @@ with lib;
> [...]
>    };
> 
> -
>    config = mkIf cfg.enable {
>      systemd.services.fancontrol = {
> -      description = "Fan speed control from lm_sensors";
> +      unitConfig.Documentation = "man:fancontrol(8)";
> +      description = "software fan control";

as it is, systemd will report `systemd[1]: Started software fan control.`
