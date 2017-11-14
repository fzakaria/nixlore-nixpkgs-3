From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:21:52 +0000
Message-ID: <31475.rc150884185@nixpkgs.nixlore.dev>
In-Reply-To: <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.patch.d8d306ce08a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150884185
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +        description = "SMTP port";
> +      };
> +
> +      smtpPassword = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = "SMTP user password";
> +      };

`smtpPassword` and `secretKeyBase` will end world-readable up in the nix store. This might be not desired depending on the deployment. Until https://github.com/NixOS/nix/issues/8 is solved we add the option to store secrets in a dedicated file, that is copied/loaded at runtime by the service. As the configuration is created at build time, substitution with sed can be used to replace a password place holder with a concrete value.
