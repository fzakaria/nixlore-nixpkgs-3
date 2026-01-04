From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Sun, 04 Jan 2026 12:52:51 +0000
Message-ID: <476275.rc2659644284@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2659644284
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260104125251.4AGT2w1p-o7VlBHX9x4vYRiQ5jR_nGEGbR4T1tgspcc@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,144 @@
> [...]
> +      ];
> +
> +      environment = {
> +        SUB_STORE_FRONTEND_HOST = cfg.host;
> +        SUB_STORE_FRONTEND_PORT = toString cfg.frontendPort;
> +        SUB_STORE_BACKEND_API_HOST = cfg.host;
> +        SUB_STORE_BACKEND_API_PORT = toString cfg.port;
> +        SUB_STORE_DATA_BASE_PATH = "%S/sub-store";

Is it better to document this as submodule options in `cfg.settings` instead?
