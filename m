From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 21:57:12 +0000
Message-ID: <66978.rc325403763@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325403763
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,90 @@
> [...]
> +      };
> +      restartIfChanged = false;
> +      path = [ pkgs.curl pkgs.gnused pkgs.gnugrep pkgs.systemd config.nix.package config.system.build.nixos-rebuild ];
> +      script = ''
> +        set -e
> +        echo "attempting to fetch configuration from Digital Ocean user data..."
> +        export HOME=/root
> +        export NIX_PATH=/nix/var/nix/profiles/per-user/root/channels/nixos:nixos-config=/etc/nixos/configuration.nix:/nix/var/nix/profiles/per-user/root/channels

These env vars can probably be moved to `systemd.services.digitalocean-init.environment`. And `NIX_PATH` could maybe be set to `environment.sessionVariables.NIX_PATH` if that makes sense here.
