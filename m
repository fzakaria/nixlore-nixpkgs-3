From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 10 Jul 2019 12:02:30 +0000
Message-ID: <63589.rc302027610@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc302016761@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc302016761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r302027610
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,145 @@
> [...]
> +      preStart = ''
> +        # run automatic database init and migration scripts
> +        ${pkgs.mautrix-telegram.alembic}/bin/alembic -x config='${serviceConfig}' upgrade head
> +      '';
> +
> +      serviceConfig = {
> +        DynamicUser = true;
> +        StateDirectory = baseNameOf dataDir;

`StateDirectory = baseNameOf dataDir` makes systemd create `/var/lib/mautrix-telegram`.
Everything is contained within that directory.
