From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: do not use nogroup
Date: Sat, 20 Jul 2019 11:56:34 +0000
Message-ID: <65078.rc305577473@nixpkgs.nixlore.dev>
In-Reply-To: <65078.rc305576624@nixpkgs.nixlore.dev>
References: <65078@nixpkgs.nixlore.dev> <65078.rc305576624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65078#discussion_r305577473
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
> @@ -403,18 +403,12 @@ in {
> [...]
> -                chmod 400 ${cfg.configDir}/cert.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.cert} ${cfg.configDir}/cert.pem
>                ''}
>                ${optionalString (cfg.declarative.key != null) ''
> -                cp ${toString cfg.declarative.key} ${cfg.configDir}/key.pem
> -                chown ${cfg.user}:${cfg.group} ${cfg.configDir}/key.pem
> -                chmod 400 ${cfg.configDir}/key.pem
> +                install -Dm400 -o ${cfg.user} -g ${cfg.group} ${toString cfg.declarative.key} ${cfg.configDir}/key.pem

I see NixOS modules as something system-wide, so pointing config files into a specific user generally looks weird to me. Maybe we want to document the restriction of not being able to point configDir inside a specific homedir somewhere in the release notes for now.

If you want to use syncthing to sync parts of your homedir, and manage its configuration from your user session too, you're probably much better off by using the [syncthing home-manager module](https://github.com/rycee/home-manager/blob/master/modules/services/syncthing.nix) which creates a systemd user unit, and runs as that user.
