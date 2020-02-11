From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Tue, 11 Feb 2020 16:40:07 +0000
Message-ID: <77622.rc377755730@nixpkgs.nixlore.dev>
In-Reply-To: <77622.rc377752733@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.rc377752733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r377755730
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -91,24 +112,36 @@ let cfg = config.system.autoUpgrade; in
> [...]
> +
> +          if [ "''${booted}" = "''${built}" ]; then
>              ${nixos-rebuild} switch ${toString cfg.flags}
> -        '';
> +          ${optionalString (cfg.rebootWindow != null) ''
> +            elif [[ "''${current_time}" < "${cfg.rebootWindow.lower}" ]] || \
> +                 [[ "''${current_time}" > "${cfg.rebootWindow.upper}" ]]; then
> +              echo "Outside of configured reboot window, skipping."

I guess we'd have to introduce a new option for that though. And maybe we'd need to make the days explicit too then, my servers only have a maintenance window  once per week, for instance, not every day...
We might be able to make the whole thing more flexible by integrating with systemd somehow instead of comparing strings ourselves, but I'd have to think a bit about how that could be done.
