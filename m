From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.jsonlines: init at 1.2.0
Date: Tue, 22 Oct 2019 20:42:49 +0000
Message-ID: <71705.rc337739725@nixpkgs.nixlore.dev>
In-Reply-To: <71705.rc337709376@nixpkgs.nixlore.dev>
References: <71705@nixpkgs.nixlore.dev> <71705.rc337709376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71705#discussion_r337739725
X-GitHub-Login: sondr3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jsonlines/default.nix b/pkgs/development/python-modules/jsonlines/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  checkInputs = [ tox flake8 pep8-naming pytest pytestcov pytestpep8 ];
> +  doCheck = false; # tox fails
> +  checkPhase = ''
> +    tox

Oh wait, I see why, using `pypi` doesn't include the tests in their release. I'll use GitHub instead.
