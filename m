From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fancontrol: add test etc from #70933
Date: Tue, 29 Oct 2019 07:28:57 +0000
Message-ID: <72065.rc339922578@nixpkgs.nixlore.dev>
In-Reply-To: <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
References: <72065@nixpkgs.nixlore.dev> <72065.patch.b9a4fdf6ca3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72065#discussion_r339922578
X-GitHub-Login: markuskowa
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

```suggestion
      description = "Software fan control";
```
