From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 10:22:57 +0000
Message-ID: <60788.rc319898003@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc318263624@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc318263624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319898003
X-GitHub-Login: alyssais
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

Migrating an empty DB will be slow and error prone, if nothing else, since it has to construct it migration by migration and some of those migrations may not have been touched for years.
