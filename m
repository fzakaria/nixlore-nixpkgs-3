From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Wed, 23 Sep 2026 19:04:28 +0000
Message-ID: <566279.rc4086206874@nixpkgs.nixlore.dev>
In-Reply-To: <566279.patch.f577d3a5f8c4@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.patch.f577d3a5f8c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4086206874
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923190428.BqffCpS23JjiGknTVzk1zU4Z1ylJ5sy2km-LGKLuEQQ@z>

> diff --git a/nixos/modules/services/web-apps/opengym.nix b/nixos/modules/services/web-apps/opengym.nix
> @@ -0,0 +1,196 @@
> [...]
> +        DynamicUser = true;
> +        ProtectSystem = "strict";
> +        ProtectHome = true;
> +        PrivateTmp = true;
> +      };
> +    };
> +
> +    services.caddy = lib.mkIf cfg.caddyIntegration.enable {

Nice to provide caddy integration, would it be possible to add one for nginx as well ? (In my experience nginx is more common in nixpkgs)
