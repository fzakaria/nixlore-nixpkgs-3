From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/t3code: init
Date: Fri, 04 Dec 2026 09:18:48 +0000
Message-ID: <566470.rc4797843053@nixpkgs.nixlore.dev>
In-Reply-To: <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
References: <566470@nixpkgs.nixlore.dev> <566470.patch.75d2c513797d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566470#discussion_r4797843053
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204091848.hN3N37jDR3hx0YP4ZLoHyMMrim7qmAIks7Y75BIddGU@z>

> diff --git a/nixos/modules/services/web-apps/t3code.nix b/nixos/modules/services/web-apps/t3code.nix
> @@ -0,0 +1,99 @@
> [...]
> +        RestartSec = 5;
> +      };
> +    };
> +
> +    users.users.${cfg.user} = lib.mkMerge [
> +      {
> +        linger = true;
> +        packages = [ cfg.package ];

```suggestion
        packages = [ cfg.package ] ++ cfg.package.runtimePackages or [ ];
```

#597431
