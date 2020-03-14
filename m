From: "martinbaillie" <martinbaillie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 23:14:28 +0000
Message-ID: <82537.rc392626818@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392601168@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392601168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392626818
X-GitHub-Login: martinbaillie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
> @@ -0,0 +1,54 @@
> [...]
> +      description = "The port to listen on for tunnel traffic (0=autoselect).";
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    systemd.services.tailscale = {
> +      description = "Tailscale daemon";
> +      path = with pkgs; [ iproute iptables ];

I've now moved these to `wrapProgram` in the package itself.
