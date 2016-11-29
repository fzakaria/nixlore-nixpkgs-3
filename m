From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add config.services.xserver.windowManager.sway
Date: Tue, 29 Nov 2016 07:06:09 +0000
Message-ID: <19663.rc89951023@nixpkgs.nixlore.dev>
In-Reply-To: <19663.patch.59260c684def@nixpkgs.nixlore.dev>
References: <19663@nixpkgs.nixlore.dev> <19663.patch.59260c684def@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19663#discussion_r89951023
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/window-managers/sway.nix b/nixos/modules/services/x11/window-managers/sway.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +{
> +  options.services.xserver.windowManager = {
> +    sway = swayOption "sway";
> +  };
> +
> +  config = mkMerge [
> +    (mkIf wmCfg.sway.enable (swayConfig "sway" pkgs.sway wmCfg.sway))

Why using a `mkMerge` and a function to generate the config?
