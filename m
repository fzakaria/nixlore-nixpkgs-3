From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:21:24 +0000
Message-ID: <49413.rc475195328@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473920333@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473920333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475195328
X-GitHub-Login: timokau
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

Ah, that makes sense. I'm not very experienced with databases that are not simply `sqlite` files :smile:
