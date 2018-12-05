From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: simplify dataDir management, tweaks
Date: Wed, 05 Dec 2018 01:47:17 +0000
Message-ID: <51535.rc238906033@nixpkgs.nixlore.dev>
In-Reply-To: <51535.patch.cd6b33ba853d@nixpkgs.nixlore.dev>
References: <51535@nixpkgs.nixlore.dev> <51535.patch.cd6b33ba853d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51535#discussion_r238906033
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -193,27 +194,21 @@ in
> [...]
> -
> -        preStart = ''
> -          if ! test -e ${cfg.dataDir}; then
> -            mkdir -m 0700 -p ${cfg.dataDir}
> -            chown -R ${cfg.user} ${cfg.dataDir}
> -          fi
> -        '';
> +        unitConfig.RequiresMountsFor = "/var/lib/cockroachdb";

From `systemd.exec(5)`:

> Units with WorkingDirectory=, RootDirectory=, RootImage=, RuntimeDirectory=, StateDirectory=, CacheDirectory=, LogsDirectory= or ConfigurationDirectory= set automatically gain dependencies of type Requires= and After= on all mount units required to access the specified paths. This is equivalent to having them listed explicitly in RequiresMountsFor=.
