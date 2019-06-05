From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 05 Jun 2019 17:38:53 +0000
Message-ID: <60151.rc290855517@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r290855517
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,62 @@
> [...]
> +      after = [ "network.target" "matrix-synapse.service" ];
> +      wantedBy = [ "multi-user.target" ];
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = "mautrix-telegram";
> +        ExecStart = ''
> +          ${pkgs.mautrix-telegram}/bin/mautrix-telegram -c "${configFile}/config.yaml"

It's unfortunately not documented in the bridge's wiki since this is usually not a problem when setting up the bridge in a git checkout of `mautrix-telegram`.

I simply did a `ln -sf ${pkgs.mautrix-telegram}/alembic alembic` with in a `preStart` hook of the `systemd` service back then. Unless you have any better ideas that should be the way to go :)
