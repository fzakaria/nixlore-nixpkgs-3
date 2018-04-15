From: "bdarnell" <bdarnell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockroachdb: create service
Date: Sun, 15 Apr 2018 19:36:35 +0000
Message-ID: <38665.rc181594245@nixpkgs.nixlore.dev>
In-Reply-To: <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
References: <38665@nixpkgs.nixlore.dev> <38665.patch.79fbbb3f7e7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38665#discussion_r181594245
X-GitHub-Login: bdarnell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,162 @@
> [...]
> +                chown -R ${cfg.user} ${cfg.dataDir}
> +            fi
> +          '';
> +
> +        serviceConfig =
> +          { ExecStart = "${cockroachdb}/bin/cockroach start --logtostderr --cache=${cfg.cache} "
> +                      + "--http-host=${cfg.httpHost} --http-port=${toString cfg.httpPort} "
> +                      + "--max-sql-memory=${cfg.maxSqlMemory} --port=${toString cfg.port} "

Is this smart enough to escape the `%` character in `maxSqlMemory`? We've seen that problem with systemd files before (which is why we now recognize `0.25` as equivalent to `25%` in CRDB 2.0)
