From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgis: allow on Darwin
Date: Wed, 31 Jul 2019 03:00:43 +0000
Message-ID: <65460.rc309021843@nixpkgs.nixlore.dev>
In-Reply-To: <65460.rc309020244@nixpkgs.nixlore.dev>
References: <65460@nixpkgs.nixlore.dev> <65460.rc309020244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65460#discussion_r309021843
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -64,6 +65,6 @@ stdenv.mkDerivation rec {
>      homepage = https://postgis.net/;
>      license = licenses.gpl2;
>      maintainers = [ maintainers.marcweber ];
> -    platforms = platforms.linux;
> +    platforms = platforms.all;

```suggestion
    inherit (postgresql.meta) platforms;
```

also works.
