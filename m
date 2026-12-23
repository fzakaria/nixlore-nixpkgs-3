From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Wed, 23 Dec 2026 00:57:27 +0000
Message-ID: <569707.rc5026138813@nixpkgs.nixlore.dev>
In-Reply-To: <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev> <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707#discussion_r5026138813
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223005727.2idW1Rd4udHNj9fTJVTHymRIm63rUquXPO3krTT1WSg@z>

> diff --git a/nixos/modules/services/networking/hydrascale.nix b/nixos/modules/services/networking/hydrascale.nix
> @@ -0,0 +1,120 @@
> [...]
> +    boot.kernel.sysctl."net.ipv4.ip_forward" = lib.mkDefault 1;
> +
> +    # host side of the per-tailnet veth pairs (vh<hash>)
> +    networking.networkmanager.unmanaged = lib.mkIf config.networking.networkmanager.enable [
> +      "interface-name:vh*"
> +    ];
> +
> +    systemd.services.hydrascale = {

Can we use
```suggestion
    systemd.packages = [ pkgs.hydrascale ];
```
instead and run `hydrascale install` in the package's `postInstall`?
