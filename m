From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 14:56:54 +0000
Message-ID: <593588.rc5003084708@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003084708
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221145654.eDHvauke8Ibd_KlWe4EIYfLc1EbYJ2nZmE84diGshN8@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.md b/nixos/modules/services/misc/cleanuparr.md
> @@ -0,0 +1,96 @@
> [...]
> +      DATABASE_PROVIDER = "postgres";
> +      POSTGRES_HOST = "db.example.com";
> +    };
> +  };
> +}
> +```
> +
> +`POSTGRES_PORT` defaults to Npgsql's default of `5432`. systemd loads {option}`services.cleanuparr.database.passwordFile` with `LoadCredential`, and the start script exports its contents as `POSTGRES_PASS`, so the password stays out of the Nix store and the unit file.

```suggestion
`POSTGRES_PORT` defaults to Npgsql's default of `5432`. Systemd loads {option}`services.cleanuparr.database.passwordFile` with `LoadCredential`, and the start script exports its contents as `POSTGRES_PASS`, so the password stays out of the Nix store and the unit file.
```
