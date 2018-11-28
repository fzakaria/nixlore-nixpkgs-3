From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/roundcube: add roundcube module
Date: Wed, 28 Nov 2018 14:44:06 +0000
Message-ID: <48049.rc237111693@nixpkgs.nixlore.dev>
In-Reply-To: <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
References: <48049@nixpkgs.nixlore.dev> <48049.patch.1262a5ca975b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48049#discussion_r237111693
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -0,0 +1,146 @@
> [...]
> +    services.postgresql = mkIf (cfg.database.host == "localhost") {
> +      enable = true;
> +    };
> +
> +    services.phpfpm.poolConfigs.${cfg.hostName} = ''
> +      listen = /run/phpfpm/roundcube
> +      listen.owner = nginx
> +      listen.group = nginx

This might trigger the same issue as https://github.com/NixOS/nixpkgs/issues/48881, if nginx is not enabled.

Until we have something like https://github.com/NixOS/nixpkgs/issues/22067, we probably just want to always enable nginx (and document that).
