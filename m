From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 27 May 2019 15:16:42 +0000
Message-ID: <62101.rc287826322@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc287617445@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc287617445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r287826322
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

> That is, nixos-hardware is a convenient place to get a bunch of settings that work for your machine, but all the functionality comes from nixpkgs. You should be able to set it all up yourself without using nixos-hardware

Once the package is in nixpkgs, that's easily done by adding this to your NixOS config:
```nix
{
  systemd.packages = [ pkgs.throttled ];
  environment.etc."lenovo_fix.conf".source = "${pkgs.throttled}/etc/lenovo_fix.conf";

  # Or if it were in nixos-hardware
  imports = [ <nixos-hardware/lenovo/throttle-fix.nix> ];
}
```
Part of my reason against putting such trivial and partly hardware-specific modules in nixpkgs is because of https://github.com/NixOS/nixpkgs/issues/57477, but I'm hoping for that to be solved eventually so I don't have to worry about that.

Anyways, my opinion is that hardware-specific things should live in nixos-hardware, but if people really want this in nixpkgs then so be it.
