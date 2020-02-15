From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Sat, 15 Feb 2020 13:58:24 +0000
Message-ID: <77622.rc379833057@nixpkgs.nixlore.dev>
In-Reply-To: <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r379833057
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -91,24 +112,36 @@ let cfg = config.system.autoUpgrade; in
> [...]
>  
>        script = let
> -          nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
> -        in
> +        nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
> +        date = "/run/current-system/sw/bin/date";
> +        readlink = "/run/current-system/sw/bin/readlink";
> +        shutdown = "/run/current-system/sw/bin/shutdown";

I think it'd be better to make these paths relative to `pkgs.coreutils` and `pkgs.systemd`, not the current system.
