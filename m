From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] selfoss (service): fix port in service config
Date: Thu, 15 Nov 2018 16:48:05 +0000
Message-ID: <50411.rc233923145@nixpkgs.nixlore.dev>
In-Reply-To: <50411.patch.45f1e3f0e4b9@nixpkgs.nixlore.dev>
References: <50411@nixpkgs.nixlore.dev> <50411.patch.45f1e3f0e4b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50411#discussion_r233923145
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/selfoss.nix b/nixos/modules/services/web-apps/selfoss.nix
> @@ -21,7 +21,7 @@ let
>        db_database=${cfg.database.name}
>        db_username=${cfg.database.user}
>        db_password=${cfg.database.password}
> -      db_port=${if (cfg.database.port != null) then cfg.database.port
> +      db_port=${if (cfg.database.port != null) then (toString cfg.database.port)
>                      else default_port}

I would use:

```
${toString (if (cfg.database.port != null) then cfg.database.port
                    else default_port)}
```

Then default_port has the same type as `cfg.database.port`
