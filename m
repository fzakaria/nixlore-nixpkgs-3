From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Thu, 09 Dec 2021 22:16:22 +0000
Message-ID: <77622.rc766197011@nixpkgs.nixlore.dev>
In-Reply-To: <77622.rc766196543@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.rc766196543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r766197011
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -96,6 +96,30 @@ in {
>          '';
>        };
>  
> +      rebootWindow = mkOption {
> +        description = ''
> +          Define a lower and upper time value (in HH:MM format) which
> +          constitute a time window during which reboots are allowed.

Also, the `allowReboots` option should have a reference to the `rebootWindow` option like

> See `rebootWindow` for configuring the times at which a reboot is allowed.
