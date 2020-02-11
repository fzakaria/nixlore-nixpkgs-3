From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Tue, 11 Feb 2020 16:41:06 +0000
Message-ID: <77622.rc377756450@nixpkgs.nixlore.dev>
In-Reply-To: <77622.rc377752733@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.rc377752733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r377756450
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

Also, it kind of gets pushed into the next maintenance window already now, given that the service should run again then and still detect the changes between the current system and the new boot default.
