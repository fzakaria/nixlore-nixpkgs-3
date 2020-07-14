From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/steam: init
Date: Tue, 14 Jul 2020 13:22:32 +0000
Message-ID: <86480.rc454351732@nixpkgs.nixlore.dev>
In-Reply-To: <86480.rc454350081@nixpkgs.nixlore.dev>
References: <86480@nixpkgs.nixlore.dev> <86480.rc454350081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86480#discussion_r454351732
X-GitHub-Login: mkg20001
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

In case it becomes more, for convenience, etc

Didn't want to move the hardware bits here as otherwise they'd be behind an .enable

Initially wanted to make hardware also enabled by default but there was some disagreement
