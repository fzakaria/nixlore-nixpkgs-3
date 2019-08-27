From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 27 Aug 2019 19:44:18 +0000
Message-ID: <60788.rc318263624@nixpkgs.nixlore.dev>
In-Reply-To: <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.patch.b9dc3eec16d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r318263624
X-GitHub-Login: infinisil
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

Note that if this does automatic database migration, NixOS rollbacks might not work
