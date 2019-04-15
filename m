From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Mon, 15 Apr 2019 03:28:56 +0000
Message-ID: <59292.rc275197990@nixpkgs.nixlore.dev>
In-Reply-To: <59292.rc274763485@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.rc274763485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r275197990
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

I think it fails because is in the `postInstall` phase, can you move it to `installPhase`, LGTM otherwise. Before I merge it would you mind squashing the commits?
