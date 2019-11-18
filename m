From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 18 Nov 2019 20:35:43 +0000
Message-ID: <73223.rc347595955@nixpkgs.nixlore.dev>
In-Reply-To: <73223.rc344737540@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.rc344737540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r347595955
X-GitHub-Login: florianjacob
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

Maybe adding an example where `user`/`group` are different from `listen.owner`/`listen.group` to nudge people into having an individual user per phpfpm pool, and separate those from their nginx user? [The wiki has an example in that direction](https://nixos.wiki/wiki/Phpfpm)
