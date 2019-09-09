From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 00:57:09 +0000
Message-ID: <53416.rc322038957@nixpkgs.nixlore.dev>
In-Reply-To: <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.patch.66e784b794b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322038957
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/funkwhale.nix b/nixos/modules/services/web-apps/funkwhale.nix
> @@ -0,0 +1,565 @@
> [...]
> +    FUNKWHALE_API_PORT=${toString cfg.apiPort}
> +    FUNKWHALE_URL=${cfg.hostname}
> +    FUNKWHALE_HOSTNAME=${cfg.hostname}
> +    FUNKWHALE_PROTOCOL=${cfg.protocol}
> +    EMAIL_CONFIG=${cfg.emailConfig}
> +    DEFAULT_FROM_EMAIL=${cfg.defaultFromEmail}
> +    REVERSE_PROXY_TYPE=nginx
> +    DATABASE_URL=postgresql://funkwhale@:5432/funkwhale

postgresql's port comes from `config.services.postgresql.port`
