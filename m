From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Wed, 03 Jul 2019 04:54:45 +0000
Message-ID: <63589.rc299776399@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299774016@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299774016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r299776399
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-telegram.nix b/nixos/modules/services/misc/mautrix-telegram.nix
> @@ -0,0 +1,158 @@
> [...]
> +        # TODO: uncomment this once mautrix-telegram v0.5.3 is out (https://github.com/tulir/mautrix-telegram/pull/332)
> +        #EnvironmentFile = cfg.environmentFile;
> +      };
> +    };
> +
> +    # TODO: define a common option to be used by all future Matrix homeserver implementations
> +    # instead of assuming the use of Synapse.
> +    services.matrix-synapse.app_service_config_files = [ "${serviceConfig}/registration.yaml" ];

Maybe should we drop the whole automatic registration.

It contains all-powerful tokens that can be used to do pretty much anything with the homeserver.
It's unsafe to have those tokens in the world-readable store.

The module could require the user to provide a registration file explicitly.
