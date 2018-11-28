From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.uarray: init at 0.4
Date: Wed, 28 Nov 2018 12:35:35 +0000
Message-ID: <51080.rc237065157@nixpkgs.nixlore.dev>
In-Reply-To: <51080.rc236949140@nixpkgs.nixlore.dev>
References: <51080@nixpkgs.nixlore.dev> <51080.rc236949140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51080#discussion_r237065157
X-GitHub-Login: costrouc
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

https://stackoverflow.com/questions/39495429/py-test-vs-pytest-command

`pytest` is the new way to invoke the command `py.test` since 3.0
