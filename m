From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/phpfpm: run as non root user for enhanced security
Date: Mon, 11 Nov 2019 14:32:02 +0000
Message-ID: <73223.rc344737540@nixpkgs.nixlore.dev>
In-Reply-To: <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
References: <73223@nixpkgs.nixlore.dev> <73223.patch.67fc82e6cd42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73223#discussion_r344737540
X-GitHub-Login: aanderse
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

@grahamc Please let me know if these examples sufficiently clarify the `user` and `group` properties for you.

As mentioned in https://github.com/NixOS/nixpkgs/pull/65706#issuecomment-549077995 specifying a `user` and `group` was always required, and the only difference now is that the user gets a build time failure, as opposed to runtime.
