From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:54:44 +0000
Message-ID: <31223.rc148921242@nixpkgs.nixlore.dev>
In-Reply-To: <31223.rc148920656@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev> <31223.rc148920656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#discussion_r148921242
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/matrix-synapse.nix b/nixos/modules/services/misc/matrix-synapse.nix
> @@ -591,36 +629,57 @@ in {
> [...]
> +          ${pkgs.sudo}/bin/sudo -u ${pg.superUser} \
> +            ${pg.package}/bin/createdb \
> +            --owner=${cfg.database_user} \
> +            --encoding=UTF8 \
> +            --lc-collate=C \
> +            --lc-ctype=C \
> +            --template=template0 \
> +            ${cfg.database_name}

They will fail if you remove `db-created` without dropping the db/role.  It's not a very elegant solution, but it's what's used in other similar modules.
