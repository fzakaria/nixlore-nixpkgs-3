From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Thu, 22 Feb 2018 20:50:56 +0000
Message-ID: <34028.rc170088944@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165243649@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165243649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170088944
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/matomo/default.nix b/pkgs/servers/web-apps/matomo/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  # make-localhost-default-database-server.patch:
> +  #   This changes the default value of the database server field
> +  #   from 127.0.0.1 to localhost.
> +  #   unix socket authentication only works with localhost,
> +  #   but password-based SQL authentication works with both.
> +  # TODO: is upstream interested in this?

Maybe they're more sceptical, though, as 127.0.0.1 could be considered more failsafe or something. :laughing: This requires that `localhost` resolves properly to `::1` and `127.0.0.1` and such. (It's not too long ago when NixOS itself had no such entries in `/etc/hosts` as well…) Also this could be bad if MySQL is not listening on IPv6. I'll eventually try what they think, though, the PR would be simple enough. :slightly_smiling_face:
