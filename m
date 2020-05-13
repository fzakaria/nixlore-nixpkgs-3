From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/logrotate: Add options for basic paths
Date: Wed, 13 May 2020 03:25:56 +0000
Message-ID: <87702.rc424151838@nixpkgs.nixlore.dev>
In-Reply-To: <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
References: <87702@nixpkgs.nixlore.dev> <87702.patch.fe07adef7f4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87702#discussion_r424151838
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -5,26 +5,71 @@ with lib;
> [...]
> +            group = "mygroup";
> +            rotate = "weekly";
> +            keep = 5;
> +          };
> +        };
>        };
>  
>        config = mkOption {

Maybe rename to `extraConfig` as to better reflect the purpose and follow common pattern.
