From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 23:12:03 +0000
Message-ID: <82537.rc392626684@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392601471@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392601471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392626684
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,54 @@
> [...]
> +      unitConfig = {
> +        StartLimitIntervalSec = 0;
> +        StartLimitBurst = 0;
> +      };
> +
> +      serviceConfig = {
> +        ExecStart =
> +          "${getBin cfg.package}/bin/tailscaled --port ${toString cfg.port}";

You're right. Fixed, cheers.
