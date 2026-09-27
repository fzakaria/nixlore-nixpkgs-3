From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] firefly-pico: init at 1.13.0/init module
Date: Sun, 27 Sep 2026 12:09:22 +0000
Message-ID: <402036.rc4115276528@nixpkgs.nixlore.dev>
In-Reply-To: <402036.patch.2c01a71f7015@nixpkgs.nixlore.dev>
References: <402036@nixpkgs.nixlore.dev> <402036.patch.2c01a71f7015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402036#discussion_r4115276528
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260927120922.q-1DZatV6TjtucC5IoRYtUsywLAcCkeU5k1zTySQ0yU@z>

> diff --git a/nixos/modules/services/web-apps/firefly-pico.nix b/nixos/modules/services/web-apps/firefly-pico.nix
> @@ -0,0 +1,421 @@
> [...]
> +              if cfg.settings.DB_CONNECTION == "pgsql" then
> +                "firefly-pico"
> +              else if cfg.settings.DB_CONNECTION == "mysql" then
> +                "firefly-pico"
> +              else
> +                cfg.dataDir + "/storage/database/database.sqlite";
> +            defaultText = ''
> +              `cfg.dataDir + "/storage/database/database.sqlite` if DB_CONNECTION is "sqlite", `firefly-pico` if "mysql" or "pgsql"

```suggestion
              `cfg.dataDir + "/storage/database/database.sqlite"` if DB_CONNECTION is "sqlite", `firefly-pico` if "mysql" or "pgsql"
```
