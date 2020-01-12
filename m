From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Sun, 12 Jan 2020 13:04:19 +0000
Message-ID: <77532.rc365581787@nixpkgs.nixlore.dev>
In-Reply-To: <77532.rc365581450@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.rc365581450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r365581787
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/roundcube.nix b/nixos/modules/services/mail/roundcube.nix
> @@ -116,12 +133,26 @@ in
> [...]
> +        name = cfg.database.username;
> +        ensurePermissions = {
> +          "DATABASE ${cfg.database.username}" = "ALL PRIVILEGES";
> +        };
> +      } ];
>      };
>  
> +    users.users.${user} = mkIf localDB {

the reason is just that it was nginx before, so as to minimize the risk of breakage.
