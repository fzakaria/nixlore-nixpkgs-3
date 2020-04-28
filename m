From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: run nginx-config-reload as the nginx user and group
Date: Tue, 28 Apr 2020 17:28:00 +0000
Message-ID: <85820.c620747457@nixpkgs.nixlore.dev>
In-Reply-To: <85820@nixpkgs.nixlore.dev>
References: <85820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85820#issuecomment-620747457
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new commit that handles the reload differently:

> nixos/nginx: run nginx-config-reload as the nginx user and group
>
> The "nginx-config-reload" script previously ran `nginx -t` as root,
> causing nginx to create files in /var/spool/nginx as the "nobody" user
> (which is the default if no user/group is specified in the nginx config
> itself).
>
> As further investigation showed [1], `nginx -t` does not only create
> files, but also tries to bind to sockets - which is a terrible thing to
> do to while just checking the configuration, which is why we removed the
> -t command from the nginx-config-reload command entirely, effectively
> aliasing it to systemctl reload nginx.service.
>
> Instead of all that, we now invoke `nginx -s reload` in the `ExecReload`
> command of `nginx.service`, which will move the unit into a failed
> state (but not stop the webserver).
>
> These failures are currently not properly propagated to the
> switch-to-configuration script, but `systemctl is-failed nginx` will
> return 0, and monitoring should detect this.
>
> [1]: https://trac.nginx.org/nginx/ticket/1506

@danbst, @aanderse, can you take a look?
