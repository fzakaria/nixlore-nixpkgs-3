From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/zeronet: init
Date: Thu, 30 Aug 2018 13:25:01 +0000
Message-ID: <44842.rc214028564@nixpkgs.nixlore.dev>
In-Reply-To: <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
References: <44842@nixpkgs.nixlore.dev> <44842.patch.9151f6960659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44842#discussion_r214028564
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zeronet.nix b/nixos/modules/services/networking/zeronet.nix
> @@ -0,0 +1,103 @@
> [...]
> +      extraConfig = "CookieAuthentication 1";
> +    };
> +    
> +    systemd.services.zeronet = {
> +      description = "zeronet";
> +      after = [ "network.target" (optionalString cfg.tor "tor.service") ];
> +      wantedBy = [ "multi-user.target" ];
> +      restartTriggers = [ zConfFile ];

Ah, this isn't needed when you reference it in ExecStart already
