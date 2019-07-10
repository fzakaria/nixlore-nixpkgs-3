From: "roosemberth" <roosemberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 10 Jul 2019 11:31:30 +0000
Message-ID: <63589.rc302016761@nixpkgs.nixlore.dev>
In-Reply-To: <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.patch.fa7701925048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r302016761
X-GitHub-Login: roosemberth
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

I think this should be an option in the module configuration aswell. I wouldn't expect something creating a file outside its state directory.
