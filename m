From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 06:49:44 +0000
Message-ID: <82537.rc392562924@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561280@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392562924
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +        StartLimitIntervalSec = 0;
> +        StartLimitBurst = 0;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${getBin cfg.package}/bin/tailscaled \
> +          ${optionalString (cfg.port != null) "--port ${toString cfg.port}"}

Nice spot, thanks (and fixed). A leftover from a previous iteration.
