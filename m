From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cockroachdb: create new service
Date: Tue, 04 Dec 2018 07:12:48 +0000
Message-ID: <51306.rc238548209@nixpkgs.nixlore.dev>
In-Reply-To: <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
References: <51306@nixpkgs.nixlore.dev> <51306.patch.45f6d9411469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51306#discussion_r238548209
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/cockroachdb.nix b/nixos/modules/services/databases/cockroachdb.nix
> @@ -0,0 +1,221 @@
> [...]
> +        wantedBy = [ "multi-user.target" ];
> +
> +        unitConfig.RequiresMountsFor = "${cfg.dataDir}";
> +
> +        preStart = ''
> +          if ! test -e ${cfg.dataDir}; then
> +            mkdir -m 0700 -p ${cfg.dataDir}
> +            chown -R ${cfg.user} ${cfg.dataDir}

@thoughtpolice: What about using the `StateDirectory` option (see `systemd.exec(5)`) instead, if `cfg.dataDir` is within `/var/lib`?
