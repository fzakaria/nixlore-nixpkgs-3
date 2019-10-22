From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.jsonlines: init at 1.2.0
Date: Tue, 22 Oct 2019 19:33:33 +0000
Message-ID: <71705.rc337709376@nixpkgs.nixlore.dev>
In-Reply-To: <71705.patch.415ebe865074@nixpkgs.nixlore.dev>
References: <71705@nixpkgs.nixlore.dev> <71705.patch.415ebe865074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71705#discussion_r337709376
X-GitHub-Login: jonringer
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

```suggestion
    pytest
```
