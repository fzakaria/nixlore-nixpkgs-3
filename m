From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 27 May 2019 16:03:34 +0000
Message-ID: <62101.rc287837724@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc287617445@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc287617445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r287837724
X-GitHub-Login: Mic92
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

This could make it hard to update `throttled` in nixpkgs without breaking the module in `nixos-hardware`. Nixos module options are an interface where we provide some sort of stability or compatibility anyway.
