From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irqbalance: systemd service config aligned with upstream
Date: Tue, 04 Feb 2020 14:20:47 +0000
Message-ID: <78448.rc374697063@nixpkgs.nixlore.dev>
In-Reply-To: <78448.patch.c24a2d3e32d8@nixpkgs.nixlore.dev>
References: <78448@nixpkgs.nixlore.dev> <78448.patch.c24a2d3e32d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78448#discussion_r374697063
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/irqbalance.nix b/nixos/modules/services/hardware/irqbalance.nix
> @@ -13,18 +13,12 @@ in
> [...]
> -          { ExecStart = "${pkgs.irqbalance}/bin/irqbalance --foreground"; };
> -        wantedBy = [ "multi-user.target" ];
> -      };
> -    };
> -
>      environment.systemPackages = [ pkgs.irqbalance ];
>  
> +    systemd.services.irqbalance.wantedBy = ["multi-user.target"];

This was still needed.
