From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Merge pull request #78358 from serokell/yorickvp/alertmanager-secret
Date: Fri, 24 Jan 2020 17:55:36 +0000
Message-ID: <78358.rc370763700@nixpkgs.nixlore.dev>
In-Reply-To: <78358.rc370762342@nixpkgs.nixlore.dev>
References: <78358@nixpkgs.nixlore.dev> <78358.rc370762342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78358#discussion_r370763700
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/prometheus/alertmanager.nix b/nixos/modules/services/monitoring/prometheus/alertmanager.nix
> @@ -127,6 +127,18 @@ in {
>            Extra commandline options when launching the Alertmanager.
>          '';
>        };
> +
> +      environmentFile = mkOption {
> +        type = types.nullOr types.path;

I checked, it won't be added to the store even when set with `environmentFile = ./local/file` due to how `systemd.services.*.serviceConfig` is implemented.
