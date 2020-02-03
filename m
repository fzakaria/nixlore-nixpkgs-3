From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.deviceTree: Allow use of dtmerge
Date: Mon, 03 Feb 2020 12:13:37 +0000
Message-ID: <67989.rc374069357@nixpkgs.nixlore.dev>
In-Reply-To: <67989.patch.2507748674b2@nixpkgs.nixlore.dev>
References: <67989@nixpkgs.nixlore.dev> <67989.patch.2507748674b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67989#discussion_r374069357
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/device-tree.nix b/nixos/modules/hardware/device-tree.nix
> @@ -4,6 +4,28 @@ with lib;
> [...]
> +      overlay = mkOption {
> +        type = types.either (types.enum [ "-" ]) types.path;
> +        description = ''
> +          The overlay file to apply, or '-' to apply parameters to the current
> +          device-tree.
> +        '';
> +        example = literalExample "[\"\${pkgs.linuxPackages_rpi.kernel}/dtbs/overlays/w1-gpio.dtbo\"]";
> +      };

Looks like `linuxPackages_rpi` is no more and you need to say which one e.g. `linuxPackages_rpi4`
