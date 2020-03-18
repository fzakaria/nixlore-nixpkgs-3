From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Wed, 18 Mar 2020 04:45:05 +0000
Message-ID: <77622.rc394104235@nixpkgs.nixlore.dev>
In-Reply-To: <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.patch.39f3eb30048e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r394104235
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -91,24 +112,36 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +          ${optionalString (cfg.rebootWindow != null) ''current_time="$(${date} +%H:%M)"''}
> +
> +          if [ "''${booted}" = "''${built}" ]; then
>              ${nixos-rebuild} switch ${toString cfg.flags}
> -        '';
> +          ${optionalString (cfg.rebootWindow != null) ''
> +            elif [[ "''${current_time}" < "${cfg.rebootWindow.lower}" ]] || \
> +                 [[ "''${current_time}" > "${cfg.rebootWindow.upper}" ]]; then

Still wrong. Example is `lower = 12:00`, `upper = 6:00`, `current = 18:00` -> This is within the window, but the code doesn't do it then.

After a bit of thinking, I'd say the best way to correctly implement this is to: Determine if `lower > upper`, and if so, flip them around. Then check whether `lower < cur < upper`, and toggle this result if `lower > upper` from before. If the result is true, do the reboot, otherwise don't.
