From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NixOS/auto-upgrade: offer the possibility to define a reboot window during which the system may be automatically rebooted
Date: Tue, 11 Feb 2020 16:38:18 +0000
Message-ID: <77622.rc377754535@nixpkgs.nixlore.dev>
In-Reply-To: <77622.rc377752733@nixpkgs.nixlore.dev>
References: <77622@nixpkgs.nixlore.dev> <77622.rc377752733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77622#discussion_r377754535
X-GitHub-Login: Mic92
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

Or just `shutdown -r "${cfg.rebootWindow.lower}"`.
