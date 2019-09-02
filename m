From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Mon, 02 Sep 2019 07:09:24 +0000
Message-ID: <60788.rc319829413@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc318263624@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc318263624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r319829413
X-GitHub-Login: ghost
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

I thought the migrate task worked fine for an empty database on my deployment. I would say I will take a look but I'm pretty busy. If it doesn't work for an empty database, we will of course need that.
