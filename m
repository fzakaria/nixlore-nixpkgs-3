From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 06:04:04 +0000
Message-ID: <51080.rc236949140@nixpkgs.nixlore.dev>
In-Reply-To: <51080.patch.8b6b45c7424b@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.patch.8b6b45c7424b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r236949140
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +  };
> +
> +  checkInputs = [ pytest nbval pytestcov numba ];
> +  propagatedBuildInputs = [ matchpy numpy astunparse typing-extensions black ];
> +
> +  checkPhase = ''
> +    ${python.interpreter} extract_readme_tests.py
> +    pytest

```suggestion
    py.test
```
Seems to be their suggestion https://github.com/Quansight-Labs/uarray#testing
