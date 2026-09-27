From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:19:33 +0000
Message-ID: <565378.rc4115676049@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.41061e34db1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115676049
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927141933.ah9UiA1mBAOHWjHWTaFM_K4h3dDiKpRccRrmPPGW210@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +          SystemCallArchitectures = "native";
> +          SystemCallFilter = [
> +            "@system-service @resources"
> +            "~@privileged"
> +          ];
> +          UMask = "0077";
> +        }
> +        // cfg.extraServiceConfig;

```suggestion
        };
```
