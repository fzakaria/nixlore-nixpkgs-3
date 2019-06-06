From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/mautrix-telegram: init module
Date: Thu, 06 Jun 2019 23:08:21 +0000
Message-ID: <60151.rc291404577@nixpkgs.nixlore.dev>
In-Reply-To: <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
References: <60151@nixpkgs.nixlore.dev> <60151.patch.ea3ec8f39e2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60151#discussion_r291404577
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,58 @@
> [...]
> +        '';
> +        Restart = "on-failure";
> +      };
> +    };
> +
> +    services.matrix-synapse.app_service_config_files = [ "${configFile}/registration.yaml" ];
> +
> +  };

If you intend to maintain this module, you can set `meta.maintainers`.
