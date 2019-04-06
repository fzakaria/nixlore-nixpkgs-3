From: "bricewge" <bricewge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: add service
Date: Sat, 06 Apr 2019 01:51:33 +0000
Message-ID: <56719.rc272779299@nixpkgs.nixlore.dev>
In-Reply-To: <56719.rc271721814@nixpkgs.nixlore.dev>
References: <56719@nixpkgs.nixlore.dev> <56719.rc271721814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56719#discussion_r272779299
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/miniflux.nix b/nixos/modules/services/web-apps/miniflux.nix
> @@ -0,0 +1,97 @@
> [...]
> +    }
> +    if ! db_exists "${dbName}"; then
> +      ${pgsu} ${pgbin}/psql postgres -c "CREATE ROLE ${dbUser} WITH LOGIN NOCREATEDB NOCREATEROLE ENCRYPTED PASSWORD '${dbPassword}'"
> +      ${pgsu} ${pgbin}/createdb --owner "${dbUser}" "${dbName}"
> +      ${pgsu} ${pgbin}/psql "${dbName}" -c "CREATE EXTENSION IF NOT EXISTS hstore"
> +    fi
> +
> +    if [ -z "${toString cfg.adminCredentialsFile}" ]; then

Also fixed.
