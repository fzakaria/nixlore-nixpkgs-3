From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cleanuparr: init
Date: Mon, 21 Dec 2026 14:51:53 +0000
Message-ID: <593588.rc5003014608@nixpkgs.nixlore.dev>
In-Reply-To: <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
References: <593588@nixpkgs.nixlore.dev> <593588.patch.ef9fde00773a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593588#discussion_r5003014608
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261221145153.Y5mSEVdM9rBZ3SCWvXqFHYlrkPSeF1EnZWHPMVl6J2o@z>

> diff --git a/nixos/modules/services/misc/cleanuparr.md b/nixos/modules/services/misc/cleanuparr.md
> @@ -0,0 +1,96 @@
> [...]
> +    };
> +  };
> +}
> +```
> +
> +`POSTGRES_PORT` defaults to Npgsql's default of `5432`. systemd loads {option}`services.cleanuparr.database.passwordFile` with `LoadCredential`, and the start script exports its contents as `POSTGRES_PASS`, so the password stays out of the Nix store and the unit file.
> +
> +`POSTGRES_EXTRA_PARAMS` appends Npgsql connection-string parameters, such as `SSL Mode=Require`, without validation.

I think some spellcheck popped into the code block. `Npgsql` def confused me for a minute until I realized it's the .NET Postgres library!

```suggestion
`POSTGRES_EXTRA_PARAMS` appends Npgsql connection-string parameters, such as `sslmode=require`, without validation.
```
