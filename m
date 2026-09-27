From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ds4: init at 0-unstable-2026-09-16
Date: Sun, 27 Sep 2026 14:08:16 +0000
Message-ID: <565378.rc4115637506@nixpkgs.nixlore.dev>
In-Reply-To: <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
References: <565378@nixpkgs.nixlore.dev> <565378.patch.09fd31d397f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565378#discussion_r4115637506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927140816.Uw9Jmj688Dw01SpLxE04eJrbWe9vpwmmv7ggj4vrx9U@z>

> diff --git a/nixos/modules/services/misc/ds4.nix b/nixos/modules/services/misc/ds4.nix
> @@ -0,0 +1,320 @@
> [...]
> +      type = lib.types.nullOr lib.types.int;
> +    };
> +
> +    threads = lib.mkOption {
> +      description = "Number of inference threads (default: CPU core count).";
> +      default = null;
> +      example = 16;
> +      type = lib.types.nullOr lib.types.int;

```suggestion
      type = lib.types.nullOr lib.types.ints.positive;
```
