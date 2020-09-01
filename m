From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] epgstation: init at 1.7.4
Date: Tue, 01 Sep 2020 16:10:56 +0000
Message-ID: <49413.rc481264494@nixpkgs.nixlore.dev>
In-Reply-To: <49413.rc481238455@nixpkgs.nixlore.dev>
References: <49413@nixpkgs.nixlore.dev> <49413.rc481238455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49413#discussion_r481264494
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/epgstation/default.nix b/nixos/modules/services/video/epgstation/default.nix
> @@ -0,0 +1,277 @@
> [...]
> +    DB_PASSWORD="$(head -n1 "${cfg.database.passwordFile}")"
> +
> +    # setup configuration
> +    touch /etc/epgstation/config.json
> +    chmod 640 /etc/epgstation/config.json
> +    sed \
> +      -e "s,@password@,$PASSWORD,g" \
> +      -e "s,@dbPassword@,$DB_PASSWORD,g" \

This script is run by systemd at runtime, so I don't believe it's possible to use `substitute` functions which is a `stdenv` thing.
