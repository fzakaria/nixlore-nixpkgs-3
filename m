From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Wed, 31 Jul 2019 03:21:00 +0000
Message-ID: <63863.rc309024751@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc308859662@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc308859662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r309024751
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

Yup that's the main reason to run it from outside of the service, though that seems more what `nix run nixpkgs.yggdrasil` is for rather than making a one-time command a permanent part of the user environment - also ideally the nixos module documents all the settings so you wouldn't even have to do that!
