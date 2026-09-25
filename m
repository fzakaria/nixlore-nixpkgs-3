From: "luuumine" <luuumine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengym: init at 1.4.7, nixos/opengym: init
Date: Fri, 25 Sep 2026 09:32:53 +0000
Message-ID: <566279.rc4103139369@nixpkgs.nixlore.dev>
In-Reply-To: <566279.rc4086206874@nixpkgs.nixlore.dev>
References: <566279@nixpkgs.nixlore.dev> <566279.rc4086206874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566279#discussion_r4103139369
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260925093253.0uyBwI5hIO4ekaUTF2yjkXrg0e_NIaPN2iwyLjT9f5w@z>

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

Should be fine. I changed the options a bit so that nginx works, I believe the current config should be good. I already have caddy running so I can't really test that though.
