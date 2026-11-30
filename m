From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openlist: init
Date: Mon, 30 Nov 2026 06:56:24 +0000
Message-ID: <543514.rc4735857406@nixpkgs.nixlore.dev>
In-Reply-To: <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
References: <543514@nixpkgs.nixlore.dev> <543514.patch.a6dd91c22e21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543514#discussion_r4735857406
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130065624.F_GLP_jHYIAf2H3-wX-rZ008TSC7eLzcqxOGUYK3HfA@z>

> diff --git a/nixos/modules/services/web-apps/openlist.nix b/nixos/modules/services/web-apps/openlist.nix
> @@ -0,0 +1,398 @@
> [...]
> +
> +                - https://registry.npmmirror.com/@openlist-frontend/openlist-frontend/$version/files/dist/
> +                - https://cdn.jsdelivr.net/npm/@openlist-frontend/openlist-frontend@$version/dist/
> +                - https://unpkg.com/@openlist-frontend/openlist-frontend@$version/dist/
> +
> +                Keep empty to use local dist resources.
> +              '';
> +            };

Since `settings` is already a freeform rfc42 submodule, we should drop boilerplate upstream options that only mirror upstream defaults (`site_url`, `cdn`, `token_expires_in`, `database.{type,host,port,user,name,table_prefix,ssl_mode}`, `scheme.{force_https,unix_file,unix_file_perm}`).

With `mutableConfig = true`, declaring these with default values causes `jq -s '.[0] * .[1]'` to overwrite runtime changes in `config.json` (like `site_url`) on every restart even when the user never set them in nix. Keeping only options that need module-side defaults, validation, or secret/credential handling avoids this.
