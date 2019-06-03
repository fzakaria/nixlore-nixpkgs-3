From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throttled: fix for Intel CPU throttling issues
Date: Mon, 03 Jun 2019 16:49:15 +0000
Message-ID: <62101.rc289938789@nixpkgs.nixlore.dev>
In-Reply-To: <62101.rc289297748@nixpkgs.nixlore.dev>
References: <62101@nixpkgs.nixlore.dev> <62101.rc289297748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62101#discussion_r289938789
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/throttled.nix b/nixos/modules/services/hardware/throttled.nix
> @@ -0,0 +1,19 @@
> [...]
> +  options = {
> +    services.throttled = {
> +      enable = mkEnableOption "fix for Intel CPU throttling";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.packages = [ pkgs.throttled ];

This will not make it automatically started:

```
$ systemctl status lenovo_fix
● lenovo_fix.service - Stop Intel throttling
   Loaded: loaded (/nix/store/a0zg97bwn74k2mn7wxhzibrf3d3rbnqq-throttled-0.6/lib/systemd/system/lenovo_fix.service; linked; vendor preset: enabled)
   Active: inactive (dead)
```

We need to explicitly have a `wantedBy` attribute set in nix code so it will started on bootup and after `nixos-rebuild switch`.
