From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Fri, 12 Apr 2019 05:27:21 +0000
Message-ID: <59292.rc274763485@nixpkgs.nixlore.dev>
In-Reply-To: <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274763485
X-GitHub-Login: marsam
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

you need to create an empty `$out/bin`, because the current PostgreSQL extension mechanism requires a bin directory, see https://github.com/NixOS/nixpkgs/issues/22653
