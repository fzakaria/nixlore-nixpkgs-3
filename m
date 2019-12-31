From: "seqizz" <seqizz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-postgresql-netfields: init at 1.2.2
Date: Tue, 31 Dec 2019 09:32:21 +0000
Message-ID: <66208.rc362180570@nixpkgs.nixlore.dev>
In-Reply-To: <66208.rc362121016@nixpkgs.nixlore.dev>
References: <66208@nixpkgs.nixlore.dev> <66208.rc362121016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66208#discussion_r362180570
X-GitHub-Login: seqizz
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

Well, I managed to run tests, but looks like it requires connection to a postgres database. Kept the changes as comment for future reference, if we can somehow supply that later.
