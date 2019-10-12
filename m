From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: fix postgresql/redis test
Date: Sat, 12 Oct 2019 00:39:38 +0000
Message-ID: <68441.rc334211315@nixpkgs.nixlore.dev>
In-Reply-To: <68441.rc323033769@nixpkgs.nixlore.dev>
References: <68441@nixpkgs.nixlore.dev> <68441.rc323033769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68441#discussion_r334211315
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nextcloud/with-postgresql-and-redis.nix b/nixos/tests/nextcloud/with-postgresql-and-redis.nix
> @@ -46,7 +46,7 @@ in {
>        systemd.services.redis = {
>          preStart = ''
>            mkdir -p /var/run/redis
> -          chown ${config.services.redis.user}:${config.services.nginx.group} /var/run/redis
> +          chown redis:${config.services.nginx.group} /var/run/redis

makes more sense, i don't dabble much with systemd, it's next on my plate. Thanks!
