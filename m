From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 16:34:27 +0000
Message-ID: <82537.rc392601019@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392561240@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392561240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392601019
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,59 @@
> [...]
> +    enable = mkEnableOption "Tailscale daemon";
> +
> +    package = mkOption {
> +      type = types.package;
> +      default = pkgs.tailscale;
> +      defaultText = "pkgs.tailscale";
> +      description = "The package providing Tailscale.";
> +    };

Yes, overlays would be a fine way to do this unless either

- Somebody is likely to want multiple versions of the same package at once for some reason
- Using a non-default tailscale package is common enough that it makes sense to offer this option as a convenience.
