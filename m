From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/fancontrol: init
Date: Wed, 25 Sep 2019 15:28:23 +0000
Message-ID: <69398.rc328191035@nixpkgs.nixlore.dev>
In-Reply-To: <69398.rc328184950@nixpkgs.nixlore.dev>
References: <69398@nixpkgs.nixlore.dev> <69398.rc328184950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69398#discussion_r328191035
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/fancontrol.nix b/nixos/modules/services/hardware/fancontrol.nix
> @@ -0,0 +1,46 @@
> [...]
> +let
> +  cfg = config.hardware.fancontrol;
> +  configFile = pkgs.writeText "fan.conf" cfg.config;
> +
> +in {
> +
> +  options.hardware.fancontrol = {
> +    enable = mkEnableOption "fancontrol (requires fancontrol.config)";

i don't usually read the actual module but use nixos.org/nixos/options.html, it doesn't seem obvious to me in that context, neither is the error when not providing a config
