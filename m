From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dill: enable tests
Date: Wed, 29 Jan 2020 16:58:22 +0000
Message-ID: <78215.rc372508204@nixpkgs.nixlore.dev>
In-Reply-To: <78215.patch.215fac2ee0f2@nixpkgs.nixlore.dev>
References: <78215@nixpkgs.nixlore.dev> <78215.patch.215fac2ee0f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78215#discussion_r372508204
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dill/default.nix b/pkgs/development/python-modules/dill/default.nix
> @@ -13,15 +13,19 @@ buildPythonPackage rec {
> [...]
> +  doCheck = true;
> +  checkInputs = [ nose ];
> +  PYTHONPATH = [ "./tests" ]; # required for finding some test modules
>    checkPhase = ''
> -    for test in tests/*.py; do
> -      ${python.interpreter} $test
> -    done
> +    nosetests \

```suggestion
    PYTHONPATH=$PWD/tests:$PYTHONPATH nosetests \
```
