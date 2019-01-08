From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:53:47 +0000
Message-ID: <53599.rc245856891@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245820064@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245820064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245856891
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pastel/default.nix b/pkgs/development/python-modules/pastel/default.nix
> @@ -0,0 +1,19 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1hqbm934n5yjwn31aq8h7shrr0rcy326wrqfc856vyn0gr0sy21i";
> +  };
> +
> +  enableParallelBuilding = true;
> +
> +  doCheck = !isPy3k;

Nevermind, it's using `tox` to download the test dependencies. Switching to GitHub and specifying the test dependencies and test script myself fixes everything, and all problems with Python 3.
