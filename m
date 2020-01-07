From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoipupdate: Init the module
Date: Tue, 07 Jan 2020 21:56:06 +0000
Message-ID: <73767.rc363970555@nixpkgs.nixlore.dev>
In-Reply-To: <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
References: <73767@nixpkgs.nixlore.dev> <73767.patch.1e4bd712662c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73767#discussion_r363970555
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/geoipupdate.nix b/nixos/modules/services/misc/geoipupdate.nix
> @@ -0,0 +1,87 @@
> [...]
> +      description = "Edition IDs to update";
> +      type = listOf str;
> +      default = [ "GeoLite2-Country" "GeoLite2-City" ];
> +    };
> +
> +    extraConfig = mkOption {
> +      description = "Extra configuration to append to the configuration file";
> +      type = attrsOf str;

Instead of an `extraConfig` I suggest the approach in NixOS/rfcs#42: Have a `settings` option (of the same type as this one) where *all* settings are defined, including `AccountID` and such. These can then be defaulted in the config section below, e.g. `services.geoipupdate.settings.AccountID = mkDefault cfg.accountID`
