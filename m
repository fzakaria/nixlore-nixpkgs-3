From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Fri, 21 Aug 2020 20:38:34 +0000
Message-ID: <49413.rc474949136@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc473919667@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc473919667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r474949136
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,297 @@
> [...]
> +
> +    # setup configuration
> +    sed \
> +      -e "s,@password@,$PASSWORD,g" \
> +      -e "s,@dbPassword@,$DB_PASSWORD,g" \
> +      ${settingsTemplate} > /etc/epgstation/config.json
> +    chmod 440 /etc/epgstation/config.json
> +    chown "${username}:${groupname}" /etc/epgstation/config.json

I see. I fixed it by chmod-ing it first.
