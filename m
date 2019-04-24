From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 24 Apr 2019 10:16:21 +0000
Message-ID: <60151.rc278054339@nixpkgs.nixlore.dev>
In-Reply-To: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r278054339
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

I'm afraid that this won't work right away. As described in [the upstream docs](https://github.com/tulir/mautrix-telegram/wiki/Bridge-setup#production-setup) you need to configure a database first using `alembic`.

To get this working locally, I had to patch the `mautrix-telegram` package accordingly: https://github.com/NixOS/nixpkgs/pull/59519
