From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Mon, 01 Jul 2019 21:38:08 +0000
Message-ID: <63589.rc299227355@nixpkgs.nixlore.dev>
In-Reply-To: <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299227355
X-GitHub-Login: infinisil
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

What does this do? A code comment would be appropriate. Seeing upgrade in a preStart script has me worried regarding reproducibility.
