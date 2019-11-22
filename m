From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Fri, 22 Nov 2019 10:53:28 +0000
Message-ID: <73223.rc349538682@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc344737540@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc344737540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r349538682
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/phpfpm/default.nix b/nixos/modules/services/web-servers/phpfpm/default.nix
> @@ -199,21 +198,55 @@ in {
> [...]
> +                "pm.start_servers" = 10;
> +                "pm.min_spare_servers" = 5;
> +                "pm.max_spare_servers" = 20;
> +                "pm.max_requests" = 500;
> +              };
> +            };
> +          }
> +        '';

yeah, an example with `settings.listen.owner`/`settings.listen.group` = `nginx`, but `user`/`group`being different (at least `user`, maybe `user`=`php1`, `group`=`nginx`) seems to make sense.
