From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Thu, 23 Apr 2020 00:31:02 +0000
Message-ID: <85820.rc413423981@nixpkgs.nixlore.dev>
In-Reply-To: <85820.patch.ef78ca2d35ec@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev> <85820.patch.ef78ca2d35ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#discussion_r413423981
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -724,8 +724,16 @@ in
> [...]
>        # stopIfChanged = false;
> -      serviceConfig.Type = "oneshot";
> -      serviceConfig.TimeoutSec = 60;
> +      serviceConfig = {
> +        Type = "oneshot";
> +        TimeoutSec = 60;
> +        # User and group
> +        User = cfg.user;

@flokli why/how does `cfg.user` have permission to run `${pkgs.systemd}/bin/systemctl reload nginx.service`? :thinking:
