From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Sun, 14 Apr 2019 02:50:33 +0000
Message-ID: <59292.rc275138708@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274763485@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274763485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r275138708
X-GitHub-Login: steve-chavez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "pgRouting";
> +    repo   = pname;
> +    rev    = "refs/tags/v${version}";
> +    sha256 = "09xy5pmiwq0lxf2m8p4q5r892mfmn32vf8m75p84jnz4707z1l0j";
> +  };
> +
> +  installPhase = ''

This change somehow broke my ability to switch pg versions with `sudo nixos-rebuild test`, now I get these errors:
```
rm: cannot remove '/nix/store/8bxbi71wwpm205bd34l9xhx1vv39kzg7-postgresql-and-plugins-10.6/bin/pg_config': Permission denied
rm: cannot remove '/nix/store/8bxbi71wwpm205bd34l9xhx1vv39kzg7-postgresql-and-plugins-10.6/bin/postgres': Permission denied
rm: cannot remove '/nix/store/8bxbi71wwpm205bd34l9xhx1vv39kzg7-postgresql-and-plugins-10.6/bin/pg_ctl': Permission denied
```

**Edit**: Fixed, nvm.
