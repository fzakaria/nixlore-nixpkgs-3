From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Tue, 05 May 2020 17:18:42 +0000
Message-ID: <84073.rc420276500@nixpkgs.nixlore.dev>
In-Reply-To: <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev> <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#discussion_r420276500
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -0,0 +1,41 @@
> [...]
> +      description = "NextDNS DNS/53 to DoH Proxy";
> +      serviceConfig = {
> +        StartLimitInterval = 5;
> +        StartLimitBurst = 10;
> +        Environment = "SERVICE_RUN_MODE=1";
> +        ExecStart = "${pkgs.nextdns}/bin/nextdns run ${config.services.nextdns.arguments}";
> +        RestartSec = 120;
> +        LimitMEMLOCK = "infinity";

Why is this needed? A comment would be nice
