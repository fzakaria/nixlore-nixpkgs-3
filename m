From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 11:53:03 +0000
Message-ID: <56720.rc265950332@nixpkgs.nixlore.dev>
In-Reply-To: <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r265950332
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -255,17 +305,30 @@ in
>          # Wait for PostgreSQL to be ready to accept connections.
>          postStart =
>            ''
> -            while ! ${pkgs.sudo}/bin/sudo -u ${cfg.superUser} psql --port=${toString cfg.port} -d postgres -c "" 2> /dev/null; do
> +            PSQL="${pkgs.sudo}/bin/sudo -u ${cfg.superUser} psql --port=${toString cfg.port}"

I would move all this into a separate service that runs as `cfg.superUser` instead, because using `sudo` here uses PAM and also is dependant on the configuration of sudoers. While at it I'd probably also remove the `postStart` step altogether and use systemd notify, since PostgreSQL has support for that since quite a while.
