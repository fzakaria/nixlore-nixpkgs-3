From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sub-store: init; nixosTests.sub-store: init
Date: Tue, 06 Jan 2026 08:02:53 +0000
Message-ID: <476275.rc2664013594@nixpkgs.nixlore.dev>
In-Reply-To: <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
References: <476275@nixpkgs.nixlore.dev> <476275.patch.5ff5e2c3947f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476275#discussion_r2664013594
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260106080253.SsGY7mu-RWFRgnfCbjbC3Ls6tEKISL0lpjXFPi1BT00@z>

> diff --git a/nixos/modules/services/web-apps/sub-store.nix b/nixos/modules/services/web-apps/sub-store.nix
> @@ -0,0 +1,158 @@
> [...]
> +    frontendPort = lib.mkOption {
> +      type = lib.types.port;
> +      default = 3001;
> +      description = "The frontend port.";
> +    };
> +
> +    mergeMode = lib.mkEnableOption ''
> +      Whether to enable merge mode to serve the frontend and backend on a single port

This won't generate correct description as there will be 2 instances of `Whether to enable`.
