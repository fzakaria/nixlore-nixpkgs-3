From: "Miaourt" <Miaourt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add mastodon package and module
Date: Tue, 10 Sep 2019 11:14:51 +0000
Message-ID: <60788.rc322683865@nixpkgs.nixlore.dev>
In-Reply-To: <60788.rc318263624@nixpkgs.nixlore.dev>
References: <60788@nixpkgs.nixlore.dev> <60788.rc318263624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60788#discussion_r322683865
X-GitHub-Login: Miaourt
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

I'm really uneasy about doing migrations automatically, even more when no automatic backups is done before.

I wish there could be an option to disable it.
(Btw, thanks for your work <3 !)
