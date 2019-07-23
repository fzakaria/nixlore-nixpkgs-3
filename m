From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncthing: do not use nogroup
Date: Tue, 23 Jul 2019 14:18:48 +0000
Message-ID: <65078.rc306344997@nixpkgs.nixlore.dev>
In-Reply-To: <65078.rc305576624@nixpkgs.nixlore.dev>
References: <65078@nixpkgs.nixlore.dev> <65078.rc305576624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65078#discussion_r306344997
X-GitHub-Login: peterhoeg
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

I suggest we go ahead and merge this. The discussion about how to deal with state and data directories is really a separate issue.
