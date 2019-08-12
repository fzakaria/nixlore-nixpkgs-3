From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] clight: init
Date: Mon, 12 Aug 2019 02:50:39 +0000
Message-ID: <64309.rc312770338@nixpkgs.nixlore.dev>
In-Reply-To: <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
References: <64309@nixpkgs.nixlore.dev> <64309.patch.7c8ea897be91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64309#discussion_r312770338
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

Shouldn't these options only be set when the location provider is `manual`? If so it should be
```nix
{
  services.clight.settings = mkMerge [
    { gamma_temp = with cfg.temperature; mkDefault [ day night ]; }
    (mkIf (config.location.provider == "manual") {
      latitude = mkDefault config.location.latitude;
      longitude = mkDefault config.location.longitude;
    })
  ];
}
```

Or alternatively with `optionalAttrs`
