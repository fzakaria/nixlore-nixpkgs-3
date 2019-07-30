From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Tue, 30 Jul 2019 17:56:47 +0000
Message-ID: <63863.rc308859662@nixpkgs.nixlore.dev>
In-Reply-To: <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.patch.0092074cf650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r308859662
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,181 @@
> [...]
> +      };
> +    };
> +
> +    networking.dhcpcd.denyInterfaces = cfg.denyDhcpcdInterfaces;
> +    networking.firewall.allowedUDPPorts = mkIf cfg.openMulticastPort [ 9001 ];
> +
> +    # Make yggdrasilctl available on the command line.
> +    environment.systemPackages = [ cfg.package ];

Okay so this one's just a personal wish and probably too opinionated but it'd be neat if we could get this to produce multiple outputs somehow, considering only `yggdrasilctl` really needs to be in the environment. They could also just be two separate derivations sharing the same source, not sure what's typical/standard for nixpkgs...
