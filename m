From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mautrix-telegram: add module
Date: Fri, 05 Jul 2019 16:16:35 +0000
Message-ID: <63589.rc300739042@nixpkgs.nixlore.dev>
In-Reply-To: <63589.rc299774016@nixpkgs.nixlore.dev>
References: <63589@nixpkgs.nixlore.dev> <63589.rc299774016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63589#discussion_r300739042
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

Automatic registration removed.
This allows the user to explicitly choose which homeserver implementation to use, possibly running on a remote machine.
