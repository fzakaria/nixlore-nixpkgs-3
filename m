From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Tue, 14 Jul 2020 13:19:59 +0000
Message-ID: <86480.rc454350081@nixpkgs.nixlore.dev>
In-Reply-To: <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.patch.1e98e895fa2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r454350081
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
> @@ -0,0 +1,34 @@
> [...]
> +  options.programs.steam = {
> +    enable = mkEnableOption "steam";
> +    hardware = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Whether to enable steam-hardware udev rules
> +      '';

I don't really get making another option for this that just enables `hardware.steam-hardware.enable`.
Can we remove this? You'll need to readd the bit about steam-hardware into the docs.
