From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dwm-status: add module
Date: Sun, 03 Feb 2019 20:55:37 +0000
Message-ID: <51319.rc253319042@nixpkgs.nixlore.dev>
In-Reply-To: <51319.rc253309016@nixpkgs.nixlore.dev>
References: <51319@nixpkgs.nixlore.dev> <51319.rc253309016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51319#discussion_r253319042
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/dwm-status.nix b/nixos/modules/services/misc/dwm-status.nix
> @@ -0,0 +1,70 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +
> +      serviceConfig.ExecStart =
> +        let
> +          package = pkgs.dwm-status.override {
> +            enableAlsaUtils = elem "audio" cfg.order;
> +            enableNetwork = elem "network" cfg.order;

Hmm, I don't think adding an option for that is reasonable. And adding all 4 configurations to all-packages.nix also doesn't sound very nice.

A good solution (which needs more discussion though), would be to have a global NixOS option like `system.minimalClosure`, which all modules could read and optionally do more compilation for some smaller closure sizes.

For now I think it's probably alright to leave it like this, even though dwm-status is a rust package, it's not as bad as other ones with build times.
