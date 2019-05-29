From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Wed, 29 May 2019 14:32:25 +0000
Message-ID: <60151.rc288599040@nixpkgs.nixlore.dev>
In-Reply-To: <60151.rc278054339@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.rc278054339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r288599040
X-GitHub-Login: Vskilet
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

Hello @Ma27, I went forward on this and found that alembic need a alembic folder present in 
> /nix/store/8pk3rga7dzjkpwwd17r94ya3v8pidggr-python3.7-mautrix-telegram-0.5.1/alembic

but I don't known how to use it because I don't known where alembic is execute, and I can't surcharge the option in the ini file ([alembic] script_location)
