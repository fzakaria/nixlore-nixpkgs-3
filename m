From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] turtl-server: init at 2018-11-05
Date: Fri, 16 Nov 2018 21:56:55 +0000
Message-ID: <50409.rc234360005@nixpkgs.nixlore.dev>
In-Reply-To: <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
References: <50409@nixpkgs.nixlore.dev> <50409.patch.bb414f38fdb2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50409#discussion_r234360005
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/turtl-server.nix b/nixos/modules/services/web-apps/turtl-server.nix
> @@ -0,0 +1,385 @@
> [...]
> +        preStart = ''
> +	  export TURTL_CONFIG_FILE=${turtlConfFileRelativePath} 
> +	  export TURTL_SERVER_PLUGIN_REPO=""
> +	  export TURTL_SERVER_PLUGIN_LOCATION="${cfg.plugin.location}"
> +          mkdir -p ${cfg.statePath}/{config,logs}
> +          mkdir -p ${cfg.plugin.location} ${cfg.uploads.local}
> +          ln -sf ${pkgs.turtl-server}/{bin,scripts} ${cfg.statePath}
> +          if ! test -e "${cfg.statePath}/config/.initial-created"; then

It's more conventional to use `if [ ! -f <path> ]; then`
