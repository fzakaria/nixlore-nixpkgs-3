From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 29 Dec 2019 21:24:00 +0000
Message-ID: <60788.rc361873121@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r361873121
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,475 @@
> [...]
> +    systemd.services.mastodon-init-db = lib.mkIf cfg.automaticMigrations {
> +      script = ''
> +        if [ `psql mastodon -c \
> +                "select count(*) from pg_class c \
> +                join pg_namespace s on s.oid = c.relnamespace \
> +                where s.nspname not in ('pg_catalog', 'pg_toast', 'information_schema') \
> +                and s.nspname not like 'pg_temp%';" | sed -n 3p` -eq 0 ]; then
> +          SAFETY_ASSURED=1 rake db:schema:load

```suggestion
          SAFETY_ASSURED=1 rake db:schema:load
          rake db:seed
```
Mastodon 3.0.0 [added an instance actor account](https://github.com/tootsuite/mastodon/pull/11321l) which must be seeded into a newly created production database.
