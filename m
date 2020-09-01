From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 15:41:37 +0000
Message-ID: <49413.rc481240121@nixpkgs.nixlore.dev>
In-Reply-To: <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.patch.36c16fa7e310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481240121
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +      -e "s,@dbPassword@,$DB_PASSWORD,g" \
> +      ${settingsTemplate} > /etc/epgstation/config.json
> +    chown "${username}:${groupname}" /etc/epgstation/config.json
> +
> +    # NOTE: Use password authentication, since mysqljs does not yet support auth_socket
> +    if [ ! -e /var/lib/epgstation/db-created ]; then
> +      ${pkgs.mysql}/bin/mysql -e \
> +        "GRANT ALL ON ${cfg.database.name}.* TO ${username}@localhost IDENTIFIED by \"$DB_PASSWORD\";"

the potential for a misformatted strings to blow up the mysql syntax here is kinda scaring me - could we quote these (I think mysql uses backticks)? and/or do some validation at the option-level to make sure these are only ever valid mysql identifier characters?
