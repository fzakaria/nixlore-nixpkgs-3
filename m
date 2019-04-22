From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] nixos/mautrix-whatsapp: init module Matrix<->WhatsApp Bridge
Date: Mon, 22 Apr 2019 19:54:40 +0000
Message-ID: <59211.rc277413657@nixpkgs.nixlore.dev>
In-Reply-To: <59211.rc277311656@nixpkgs.nixlore.dev>
References: <59211@nixpkgs.nixlore.dev> <59211.rc277311656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59211#discussion_r277413657
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/mautrix-whatsapp.nix b/nixos/modules/services/misc/mautrix-whatsapp.nix
> @@ -0,0 +1,65 @@
> [...]
> +    };
> +
> +    registrationPath = mkOption {
> +      type = types.path;
> +      default = "${configFile}/registration.yaml";
> +      description = ''
> +        This options will provide a path to the YAML registration file for matrix-synapse.
> +        The registration.yaml file will be generated in the nix store, so you can refer to it with <literal>config.services.mautrix-whatsapp.registrationPath</literal>. This file must be added in the matrix-synapse service options <literal>services.matrix-synapse.app_service_config_files</literal>

I'm not sure if I'm misunderstanding, but you can also set the `app_service_config_files` parameter in the `config` block.
