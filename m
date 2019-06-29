From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yggdrasil: init at 0.3.8 and add service module
Date: Sat, 29 Jun 2019 14:50:34 +0000
Message-ID: <63863.rc298801707@nixpkgs.nixlore.dev>
In-Reply-To: <63863.rc298294931@nixpkgs.nixlore.dev>
References: <63863@nixpkgs.nixlore.dev> <63863.rc298294931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63863#discussion_r298801707
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
> @@ -0,0 +1,119 @@
> [...]
> +      serviceConfig = {
> +        ExecStart = "${cfg.package}/bin/yggdrasil -useconffile /var/lib/yggdrasil/yggdrasil.conf";
> +        ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
> +        Restart = "always";
> +      };
> +    };
> +
> +    networking.firewall.allowedTCPPorts = mkIf (cfg.port != null) [ cfg.port ];

ok, but it's very hard to have a different port configured and not open the ports on all interfaces then. I would prefer it, if this would be left out of the module.
