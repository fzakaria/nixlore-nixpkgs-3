From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Fri, 28 Aug 2026 00:14:38 +0000
Message-ID: <555829.rc3876836078@nixpkgs.nixlore.dev>
In-Reply-To: <555829.patch.651b66243012@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.patch.651b66243012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3876836078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828001438.Nd72CaCu2K1YgWYQJthwEZg0f4Zxti9sSRfhW3cBDpc@z>

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +    systemd = {
> +      enable = lib.mkOption {
> +        type = lib.types.bool;
> +        default = true;
> +        description = ''
> +          Whether to enable a systemd user service for caelestia-shell.
> +        '';
> +      };

Is it otherwise running as root? This also sounds like we do not really need this option.
