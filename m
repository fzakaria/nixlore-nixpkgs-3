From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Sun, 16 Feb 2020 12:36:27 +0000
Message-ID: <77622.rc379900051@nixpkgs.nixlore.dev>
In-Reply-To: <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r379900051
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -91,24 +112,36 @@ let cfg = config.system.autoUpgrade; in
>        path = with pkgs; [ coreutils gnutar xz.bin gzip gitMinimal config.nix.package.out ];
>  
>        script = let
> -          nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
> -        in
> +        nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
> +        date     = "${pkgs.coreutils}/bin/date";

Shouldn't `date`, `readlink` and `shutdown` already be available, since `coreutils` is in the unit's `path`?
