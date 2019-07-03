From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 03 Jul 2019 05:08:34 +0000
Message-ID: <63589.rc299778330@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299227355@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299227355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299778330
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,155 @@
> [...]
> +
> +      wantedBy = [ "multi-user.target" ];
> +      wants = [ "network-online.target" ] ++ optional (cfg.homeserverService != null) cfg.homeserverService;
> +      after = [ "network-online.target" ] ++ optional (cfg.homeserverService != null) cfg.homeserverService;
> +
> +      preStart = ''
> +        cd ${pkgs.mautrix-telegram}
> +        ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config='${serviceConfig}/config.yaml' upgrade head

Comment added. This runs database migration scripts.
