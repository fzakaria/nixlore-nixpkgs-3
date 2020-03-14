From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: init at 0.96-33
Date: Sat, 14 Mar 2020 21:42:42 +0000
Message-ID: <82537.rc392621653@nixpkgs.nixlore.dev>
In-Reply-To: <82537.rc392601168@nixpkgs.nixlore.dev>
References: <82537@nixpkgs.nixlore.dev> <82537.rc392601168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82537#discussion_r392621653
X-GitHub-Login: danderson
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

Can confirm that these are required by the `tailscaled` binary in the derivation. Unfortunately that does mean that the `tailscale` CLI (which is what most people on NixOS would use directly) will pull in iproute and iptables as well, but honestly those are probably already pulled in by other things anyway.
