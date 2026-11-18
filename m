From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydrascale: init at 1.8.2; nixos/hydrascale: init
Date: Wed, 18 Nov 2026 13:59:01 +0000
Message-ID: <569707.rc4615132298@nixpkgs.nixlore.dev>
In-Reply-To: <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
References: <569707@nixpkgs.nixlore.dev> <569707.patch.6592933ca7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569707#discussion_r4615132298
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261118135901.Jt3StpBeSe5iOHPLJGtB7kc2EnypLFgb60fOTmnKzj4@z>

> diff --git a/nixos/modules/services/networking/hydrascale.nix b/nixos/modules/services/networking/hydrascale.nix
> @@ -0,0 +1,120 @@
> [...]
> +    ];
> +
> +    systemd.services.hydrascale = {
> +      description = "Hydrascale multi-tailnet manager";
> +      wants = [ "network-online.target" ];
> +      after = [ "network-online.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      reloadTriggers = [ config.environment.etc."hydrascale/config.yaml".source ];

Can't we use cfg.settings here?
