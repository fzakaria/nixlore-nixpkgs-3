From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Mon, 07 Jan 2019 23:04:34 +0000
Message-ID: <53599.rc245828632@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245820064@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245820064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245828632
X-GitHub-Login: worldofpeace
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

Also this won't build because we're missing `pytest` in `checkInputs`.
