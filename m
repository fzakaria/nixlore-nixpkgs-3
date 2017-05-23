From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Passopolis password manager service
Date: Tue, 23 May 2017 20:15:43 +0000
Message-ID: <25907.rc118095071@nixpkgs.nixlore.dev>
In-Reply-To: <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
References: <25907@nixpkgs.nixlore.dev> <25907.patch.f487bf295900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25907#discussion_r118095071
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/passopolis.nix b/nixos/modules/services/misc/passopolis.nix
> @@ -46,30 +53,30 @@ in {
> [...]
> +      path = with pkgs; optional cfg.enablePostgreSQLDatabase [
>          config.services.postgresql.package
>        ];
>        preStart = ''
>        mkdir -p ${cfg.statePath}
>        chown ${cfg.user} ${cfg.statePath}
> -      if [ "${cfg.databaseHost}" = "127.0.0.1" ]; then
> +      ${lib.optionalString cfg.enablePostgreSQLDatabase ''

this makes the intention of the user a little bit more explicit and convenient.
