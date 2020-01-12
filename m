From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/roundcube: security improvements
Date: Sun, 12 Jan 2020 12:59:05 +0000
Message-ID: <77532.rc365581450@nixpkgs.nixlore.dev>
In-Reply-To: <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
References: <77532@nixpkgs.nixlore.dev> <77532.patch.b5d692e12336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77532#discussion_r365581450
X-GitHub-Login: aanderse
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

Is there any reason to ever use `nginx` as the user? Can we consistently use `roundcube` like other modules do?
