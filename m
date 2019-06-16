From: "pasunboneleve" <pasunboneleve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] pythonPackages.pytest-watch: init at 4.2.0
Date: Sun, 16 Jun 2019 22:11:19 +0000
Message-ID: <63007.rc294102442@nixpkgs.nixlore.dev>
In-Reply-To: <63007.rc294072710@nixpkgs.nixlore.dev>
References: <63007@nixpkgs.nixlore.dev> <63007.rc294072710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63007#discussion_r294102442
X-GitHub-Login: pasunboneleve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "06136f03d5b361718b8d0d234042f7b2f203910d8568f63df2f866b547b3d4b9";
> +  };
> +
> +  # No Tests
> +  doCheck = false;
> +  buildInputs = [ pytest ];

Does not build without `pytest`. I could use `nativeBuildInputs`, but it would be pointless to have `pytest-watch` without `pytest`, right?
