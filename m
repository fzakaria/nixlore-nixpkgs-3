From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 15:04:45 +0000
Message-ID: <593588.rc5003201035@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003201035
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221150445.iWzb1GEl2SFOs8L-0eO6riJAICjtvpXgbRKh2_uGzgQ@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.nix b/nixos/modules/services/misc/cleanuparr.nix
> @@ -0,0 +1,293 @@
> [...]
> +            default = "cleanuparr";
> +            description = "PostgreSQL database name.";
> +          };
> +
> +          POSTGRES_EXTRA_PARAMS = lib.mkOption {
> +            type = lib.types.nullOr lib.types.str;
> +            default = null;
> +            example = "SSL Mode=Require;Trust Server Certificate=true";

Not sure what `Trust Server Certificate` is, possibly I'm not finding some special Npgsql docs where these sentence-case verbs are correct so lemme know if this is intentional!

```suggestion
            example = "sslmode=require;Trust Server Certificate=true";
```
