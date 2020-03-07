From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-synapse: 1.9.1 -> 1.11.1
Date: Sat, 07 Mar 2020 16:30:27 +0000
Message-ID: <80447.rc389266091@nixpkgs.nixlore.dev>
In-Reply-To: <80447.rc389248054@nixpkgs.nixlore.dev>
References: <80447@nixpkgs.nixlore.dev> <80447.rc389248054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80447#discussion_r389266091
X-GitHub-Login: mguentner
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

@kampka Suggested to use an idempotent SQL statement. This could determine whether the database exists and create it along with the user and role. After the execution, `db-created` will be created, either because the script determined that nothing is to do and exited or because the script created the resources.

sth like
```
SELECT COUNT(*) FROM pg_database WHERE datname="matrix-synapse";
```
