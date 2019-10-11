From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: fix postgresql/redis test
Date: Fri, 11 Oct 2019 23:51:00 +0000
Message-ID: <68441.rc334206794@nixpkgs.nixlore.dev>
In-Reply-To: <68441.rc323033769@nixpkgs.nixlore.dev>
References: <68441@nixpkgs.nixlore.dev> <68441.rc323033769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68441#discussion_r334206794
X-GitHub-Login: flokli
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

These lines seem to exist only to get php to be able to connect to redis.

Further down, `configureRedis = pkgs.writeScript "configure-redis"` runs `nextcloud-occ` and configures nextcloud to connect to redis at `/var/run/redis/redis.sock`.

This `preStart` tries to extend the existing `redis` systemd service to obtain a less restrictive `/run/redis` folder (which contains the unix socket file). 
However, `/run/redis` and its permissions are managed by systemd's `RuntimeDirectory` nowadays (and `/var/run/ is a symlink to `/run`), so this doesn't have the desired effect.

I'd suggest to drop the `preStart`, `services.redis.unixSocket` and `services.redis.extraConfig`, and configure nextcloud to connect to `localhost:6379`.
