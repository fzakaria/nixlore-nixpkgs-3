From: "ajarara" <ajarara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] piwik is now matomo
Date: Fri, 23 Feb 2018 03:35:17 +0000
Message-ID: <34028.rc170159588@nixpkgs.nixlore.dev>
In-Reply-To: <34028.rc165243649@nixpkgs.nixlore.dev>
References: <34028@nixpkgs.nixlore.dev> <34028.rc165243649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34028#discussion_r170159588
X-GitHub-Login: ajarara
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

Maybe a compile time option, preserving the behavior of 127..1, where --unix-auth or something expects a hosts mapping and changes it to localhost. Although that's a little more complicated :)
