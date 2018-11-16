From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turtl-server: init at 2018-11-05
Date: Fri, 16 Nov 2018 21:53:59 +0000
Message-ID: <50409.rc234359307@nixpkgs.nixlore.dev>
In-Reply-To: <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev> <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409#discussion_r234359307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/turtl-server.nix b/nixos/modules/services/web-apps/turtl-server.nix
> @@ -0,0 +1,385 @@
> [...]
> +          Restart = "always";
> +          RestartSec = "10";
> +          LimitNOFILE = "49152";
> +        };
> +	environment = {
> +	  TURTL_CONFIG_FILE = turtlConfFileRelativePath;
> +	};
> +        unitConfig.JoinsNamespaceOf = mkIf cfg.localDatabaseCreate "postgresql.service";

From `man systemd.unit`:

> Note that this setting only has an effect if PrivateNetwork= and/or PrivateTmp= is enabled for both the unit that joins the namespace and the unit whose namespace is joined.
