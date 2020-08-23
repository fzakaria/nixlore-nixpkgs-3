From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Sun, 23 Aug 2020 09:25:52 +0000
Message-ID: <49413.rc475195769@nixpkgs.nixlore.dev>
In-Reply-To: <49413.r472995375@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.r472995375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r475195769
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation.nix b/nixos/modules/services/video/epgstation.nix
> @@ -0,0 +1,318 @@
> [...]
> +    chmod 640 /etc/epgstation/config.json
> +    sed \
> +      -e "s,@password@,$PASSWORD,g" \
> +      -e "s,@dbPassword@,$DB_PASSWORD,g" \
> +      ${settingsTemplate} > /etc/epgstation/config.json
> +    chown "${username}:${groupname}" /etc/epgstation/config.json
> +
> +    # FIXME: Use password authentication, since mysqljs does not yet support auth_socket

With the `FIXME` prefix, the comment should be rephrased. The way it is now is confusing, since it explains the current state and not what needs to be done.
