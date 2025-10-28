From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/authentik: init module, nixosTests/authentik: init tests
Date: Tue, 28 Oct 2025 17:31:28 +0000
Message-ID: <456491.rc2470442766@nixpkgs.nixlore.dev>
In-Reply-To: <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
References: <456491@nixpkgs.nixlore.dev> <456491.patch.18b61d8e8ece@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456491#discussion_r2470442766
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20251028173128.-aNIZpBYQfymFf7qmlM-F_PIF2XK9PPrZTYwq_k_fG8@z>

> diff --git a/nixos/modules/services/security/authentik.nix b/nixos/modules/services/security/authentik.nix
> @@ -0,0 +1,306 @@
> [...]
> +        message = ''
> +          Authentik needs at least a secret key to run.
> +          Use either the environmentFile or secretFiles.AUTHENTIK_SECRET_KEY to provide one.
> +        '';
> +      }
> +    ];
> +
> +    services.authentik.environment = {

I would also set `AUTHENTIK_OUTPOSTS__DISCOVER` to `false`.
