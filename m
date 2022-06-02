From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Thu, 02 Jun 2022 16:50:12 +0000
Message-ID: <59211.rc888176740@nixpkgs.nixlore.dev>
In-Reply-To: <59211@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r888176740
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,131 @@
> [...]
> +        SupplementaryGroups = "matrix-synapse";
> +        UMask = 0027;
> +        Restart = "always";
> +      };
> +    };
> +
> +    users.users.mautrix-whatsapp = {};
> +    services.matrix-synapse.app_service_config_files = [ "${registrationFile}" ];

```suggestion
    services.matrix-synapse.settings.app_service_config_files = [ "${registrationFile}" ];
```
