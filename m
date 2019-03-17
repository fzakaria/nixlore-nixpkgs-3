From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Sun, 17 Mar 2019 12:26:28 +0000
Message-ID: <56720.rc266237167@nixpkgs.nixlore.dev>
In-Reply-To: <56720.rc265950332@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.rc265950332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r266237167
X-GitHub-Login: aanderse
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

@aszlig For other services which depend on having a postgresql database provisioned and have `after = [ "postgresql.service" ];` in their systemd unit will this work? My thought was that systemd would spawn both the separate service you are talking about *and* the service which depends on having a postgresql database provisioned at the same time, which could lead to problems. My systemd skills are very novice, so please forgive my ignorance here... :disappointed:
