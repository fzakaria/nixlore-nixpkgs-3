From: "jbaum98" <jbaum98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.poetry: init at 0.12.10
Date: Tue, 08 Jan 2019 01:12:02 +0000
Message-ID: <53599.rc245850855@nixpkgs.nixlore.dev>
In-Reply-To: <53599.rc245820064@nixpkgs.nixlore.dev>
References: <53599@nixpkgs.nixlore.dev> <53599.rc245820064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53599#discussion_r245850855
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

I can answer the `pytest` part of the mystery: it appears to be downloading test dependencies by itself:
```
running install tests
running test
Searching for pytest
Reading https://pypi.org/simple/pytest/
Downloading https://files.pythonhosted.org/packages/95/6a/4122affe57eb3857874ef959a73f362e51b23812b96c92e073b16e1effd0/pytest-4.1.0-py2.py3-none-any.whl#sha256=3e65a22eb0d4f1bdbc1eacccf4a3198bf8d4049dea5112d70a0c61b00e748d02
Best match: pytest 4.1.0
Processing pytest-4.1.0-py2.py3-none-any.whl
Installing pytest-4.1.0-py2.py3-none-any.whl to /tmp/nix-build-python3.7-pastel-0.1.0.drv-0/pastel-0.1.0/.eggs
writing requirements to /tmp/nix-build-python3.7-pastel-0.1.0.drv-0/pastel-0.1.0/.eggs/pytest-4.1.0-py3.7.egg/EGG-INFO/requires.txt
```

But not sure where it's getting the tests themselves, or the dependencies.
