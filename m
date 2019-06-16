From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.toggl-cli: init at 2.1.0 (and its dependencies)
Date: Sun, 16 Jun 2019 19:03:22 +0000
Message-ID: <63092.rc294096440@nixpkgs.nixlore.dev>
In-Reply-To: <63092.patch.2088b61ffb7e@nixpkgs.nixlore.dev>
References: <63092@nixpkgs.nixlore.dev> <63092.patch.2088b61ffb7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63092#discussion_r294096440
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ptable/default.nix b/pkgs/development/python-modules/ptable/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "kxxoling";
> +    repo = "PTable";
> +    rev = "bcfdb92811ae1f39e1065f31544710bf87d3bc21";
> +    sha256 = "1cj314rp6irlvr0a2c4xffsm2idsb0hzwr38vzz6z3kbhphcb63i";
> +  };
> +
> +  checkPhase = ''
> +    python -m unittest discover

Looks like they use [`nosetests`](https://github.com/kxxoling/PTable/blob/master/Makefile#L9).
