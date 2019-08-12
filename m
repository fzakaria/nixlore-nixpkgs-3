From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 14:23:21 +0000
Message-ID: <64309.rc312950949@nixpkgs.nixlore.dev>
In-Reply-To: <64309.rc312770338@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.rc312770338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r312950949
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/clight.nix b/nixos/modules/services/x11/clight.nix
> @@ -0,0 +1,111 @@
> [...]
> +    boot.kernelModules = [ "i2c_dev" ];
> +    environment.systemPackages = with pkgs; [ clight clightd ];
> +    services.dbus.packages = with pkgs; [ clight clightd ];
> +    services.upower.enable = true;
> +
> +    services.clight.settings = {
> +      latitude = mkDefault config.location.latitude;
> +      longitude = mkDefault config.location.longitude;

Oh I just noticed those being `null` by default, but I think it would be better if their type was just `types.float` without any default. The `provider` option should control whether they are used or not (and if they are used they need to be set anyways).
