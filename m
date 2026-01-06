From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Tue, 06 Jan 2026 08:03:09 +0000
Message-ID: <476275.rc2664014785@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2664014785
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260106080309.GjnYOJHCFgxy_eDiuDqV3jkcZJ4kUOkSQX5JjNkE2uo@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,158 @@
> [...]
> +      When enabled:
> +      - {option}`services.sub-store.settings.SUB_STORE_BACKEND_MERGE` is set to `true`.
> +      - {env}`SUB_STORE_FRONTEND_BACKEND_PATH` must start with `/`.
> +      - {option}`services.sub-store.frontendPort` is ignored as the backend handles frontend delivery.
> +    '';
> +
> +    openFirewall = lib.mkEnableOption ''
> +      Whether to open firewall ports for Sub-Store.

This won't generate correct description as there will be 2 instances of `Whether to enable`.
