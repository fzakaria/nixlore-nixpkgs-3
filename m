From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Wed, 23 Sep 2026 19:13:58 +0000
Message-ID: <566279.rc4086292884@nixpkgs.nixlore.dev>
In-Reply-To: <566279.rc4086206874@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.rc4086206874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4086292884
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260923191358.KKyRToHx7AXPNerTjdhHSrxJQ6pqw3xXUbllTEBeCWs@z>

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

It sure would be a good idea. I've never used nginx but it shouldn't be that difficult
