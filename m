From: "happy-river" <happy-river@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Sun, 01 Sep 2019 15:04:09 +0000
Message-ID: <60788.rc319763764@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc318263624@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc318263624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319763764
X-GitHub-Login: happy-river
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -0,0 +1,339 @@
> [...]
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +    };
> +
> +    systemd.services.mastodon-init-db = {
> +      script = ''
> +        cd ${pkgs.mastodon}
> +        rake db:migrate

Is it possible to check whether the database is empty and in that case run `rake db:schema:load` instead of `rake db:migrate`? Running `rake db:migrate` on a database just created by `services.postgresql.ensureDatabases` gives an error in the chain of migrations.
