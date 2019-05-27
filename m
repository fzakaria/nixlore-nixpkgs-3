From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 27 May 2019 13:29:09 +0000
Message-ID: <62101.rc287791341@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc287617445@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc287617445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r287791341
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -0,0 +1,19 @@
> [...]
> +      enable = mkEnableOption "fix for Intel CPU throttling";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.throttled ];
> +
> +    environment.etc."lenovo_fix.conf".source = "${pkgs.throttled}/etc/lenovo_fix.conf";

I'm not sure if it's a good idea to have hardware-specific options in NixOS. Nixpkgs is too big and bloaty already, imagine having all of nixos-hardware available as options as well. nixos-hardware seems to have been created for exactly this reason, to not have to bloat nixpkgs with tons of hardware specific peculiarities.
