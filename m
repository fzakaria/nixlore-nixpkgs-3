From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/redshift: rework to use config file
Date: Tue, 01 Oct 2019 13:34:18 +0000
Message-ID: <50979.rc330059657@nixpkgs.nixlore.dev>
In-Reply-To: <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
References: <50979@nixpkgs.nixlore.dev> <50979.patch.3eb1de3fb4a3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50979#discussion_r330059657
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/redshift.nix b/nixos/modules/services/x11/redshift.nix
> @@ -82,18 +92,21 @@ in {
> [...]
> +
> +    assertions = mkIf (cfg.configFile == generatedConfig) [ {
> +        assertion = (cfg.settings ? redshift.dawn-time) == (cfg.settings ? redshift.dusk-time);
> +        message = "Time of dawn and time of dusk must be provided together.";
> +    } ];
> +
> +    services.redshift.settings.manual = {
> +      lat = mkIf options.location.latitude.isDefined lcfg.latitude;

I think this should be something like
```nix
let
  needsLocationProvider = ! cfg.settings ? redshift.dawn-time;
in mkIf (needsLocationProvider && lcfg.provider == "manual") {
  lat = lcfg.latitude;
  lon = lcfg.longitude;
}
```

Setting `lcfg == "manual"` should force the user to set `longitude` and `latitude` if it's needed. `isDefined` doesn't do that.
