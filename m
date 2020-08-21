From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 18:24:47 +0000
Message-ID: <49413.rc474857719@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473920333@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473920333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474857719
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +      ${settingsTemplate} > /etc/epgstation/config.json
> +    chmod 440 /etc/epgstation/config.json
> +    chown "${username}:${groupname}" /etc/epgstation/config.json
> +
> +    # XXX: Use password authentication, since mysqljs does not yet support auth_socket
> +    if [ ! -e /var/lib/epgstation/db-created ]; then
> +      ${pkgs.mysql}/bin/mysql -e \
> +        "GRANT ALL ON ${cfg.database.name}.* TO ${username}@localhost IDENTIFIED by \"$DB_PASSWORD\";"

It can't, because creating databases and granting permissions are privileged operations. Since Epgstation isn't meant to be run as root, it assumes that the user have already created the database beforehand. The NixOS option `services.mysql.ensureUsers.*.ensurePermissions` is supposed to handle these kinds of scenarios, but is unusable for Epgstation because it lacks support for domain socket authentication.
