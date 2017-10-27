From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plexpy: init at 1.4.25
Date: Fri, 27 Oct 2017 06:46:20 +0000
Message-ID: <30847.rc147333355@nixpkgs.nixlore.dev>
In-Reply-To: <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
References: <30847@nixpkgs.nixlore.dev> <30847.patch.95dc36235ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30847#discussion_r147333355
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/plexpy.nix b/nixos/modules/services/misc/plexpy.nix
> @@ -0,0 +1,90 @@
> [...]
> +        PermissionsStartOnly = "true";
> +        GuessMainPID = "false";
> +        ExecStart = "${cfg.package}/bin/plexpy --datadir ${cfg.dataDir} --config ${cfg.configFile} --port ${toString cfg.port} --pidfile ${cfg.dataDir}/plexpy.pid --daemon --nolaunch";
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    networking.firewall = mkIf cfg.openFirewall {

Services should generally not modify firewall rules.
