From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-postgresql-netfields: init at 1.2.2
Date: Mon, 30 Dec 2019 23:33:39 +0000
Message-ID: <66208.rc362121016@nixpkgs.nixlore.dev>
In-Reply-To: <66208.patch.36af8d34c929@nixpkgs.nixlore.dev>
References: <66208@nixpkgs.nixlore.dev> <66208.patch.36af8d34c929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66208#discussion_r362121016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-postgresql-netfields/default.nix b/pkgs/development/python-modules/django-postgresql-netfields/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "jimfunk";
> +    repo = "${pname}";
> +    rev = "v${version}";
> +    sha256 = "1rrh38f3zl3jk5ijs6g75dxxvxygf4lczbgc7ahrgzf58g4a48lm";
> +  };
> +
> +  # Failing because of ENV variables

you can set variables like so:
```
  checkPhase = ''
    HOME=$TMPDIR SOME_VAL=FOO pytest
  '';
```
