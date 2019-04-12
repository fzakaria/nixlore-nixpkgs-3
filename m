From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgrouting: init at 2.6.2
Date: Fri, 12 Apr 2019 05:22:08 +0000
Message-ID: <59292.rc274762792@nixpkgs.nixlore.dev>
In-Reply-To: <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
References: <59292@nixpkgs.nixlore.dev> <59292.patch.1f69a954e620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59292#discussion_r274762792
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pgrouting.nix b/pkgs/servers/sql/postgresql/ext/pgrouting.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake perl ];
> +  buildInputs = [ postgresql boost gmp cgal mpfr ];
> +
> +  src = fetchFromGitHub {
> +    owner  = "pgRouting";
> +    repo   = pname;
> +    rev    = "refs/tags/v${version}";

Using `ref/tags/` is not really necessary since [tags have precedence over branches](https://git-scm.com/docs/git-rev-parse.html#_specifying_revisions)
```suggestion
    rev    = "v${version}";
```
