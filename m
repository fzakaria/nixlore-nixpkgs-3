From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wordcloud: init at 1.6.0
Date: Mon, 10 Feb 2020 03:53:08 +0000
Message-ID: <79388.rc376859240@nixpkgs.nixlore.dev>
In-Reply-To: <79388.patch.d1adac3f8ded@nixpkgs.nixlore.dev>
References: <79388@nixpkgs.nixlore.dev> <79388.patch.d1adac3f8ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79388#discussion_r376859240
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib numpy pillow ];
> +
> +  # Tests require extra dependencies
> +  checkInputs = [ codecov coverage flake8 mock pytest pytestcov pytest-sugar setuptools twine wheel ];
> +  checkPhase = ''
> +    python setup.py test

this project isn't setup to have setuptools run the test suite, please change:
```suggestion
      # skip tests which make assumptions about installation
  checkPhase = ''
    pytest -k 'not cli_as_executable'
  '';
```
