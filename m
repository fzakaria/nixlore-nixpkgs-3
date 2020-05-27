From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.hiyapyco: init at 0.4.16
Date: Wed, 27 May 2020 21:58:27 +0000
Message-ID: <88871.rc431466701@nixpkgs.nixlore.dev>
In-Reply-To: <88871.patch.9d4772b67211@nixpkgs.nixlore.dev>
References: <88871@nixpkgs.nixlore.dev> <88871.patch.9d4772b67211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88871#discussion_r431466701
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiyapyco/default.nix b/pkgs/development/python-modules/hiyapyco/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1qb7fb90jzpzx84adzwsabxq4hb5nc44szxn08nxkr2flzp1kvpz";
> +  };
> +
> +  propagatedBuildInputs = [ pyyaml jinja2 ];
> +
> +  meta = with lib; {

There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
