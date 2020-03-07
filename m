From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 11:27:28 +0000
Message-ID: <80447.rc389248054@nixpkgs.nixlore.dev>
In-Reply-To: <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.patch.849e16888f43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389248054
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -669,30 +669,43 @@ in {
> [...]
>        wantedBy = [ "multi-user.target" ];
>        preStart = ''
>          ${cfg.package}/bin/homeserver \
>            --config-path ${configFile} \
>            --keys-directory ${cfg.dataDir} \
>            --generate-keys
> +      '' + optionalString (usePostgresql && cfg.create_local_database) ''
> +        if ! test -e "${cfg.dataDir}/db-created"; then

This will cause issues with setups that were created on nixos-unstable while ensureDatabases were used as in those cases a database was created with touching `${cfg.dataDir}/db-created`.

Any ideas atm how we can work around this?
