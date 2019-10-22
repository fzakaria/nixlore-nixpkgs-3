From: "sondr3" <sondr3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackage.jsonlines: init at 1.2.0
Date: Tue, 22 Oct 2019 20:19:02 +0000
Message-ID: <71705.rc337729344@nixpkgs.nixlore.dev>
In-Reply-To: <71705.rc337709376@nixpkgs.nixlore.dev>
References: <71705@nixpkgs.nixlore.dev> <71705.rc337709376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71705#discussion_r337729344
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

Thanks, a little progress. Now it instead finds no tests and exits with `code 5`:

```
running install tests
/nix/store/afxxp90mqz8mhxxyvf9fjgkx8wx6m18a-python3.7-pep8-1.7.1/lib/python3.7/site-packages/pep8.py:110: FutureWarning: Possible nested set at position 1
  EXTRANEOUS_WHITESPACE_REGEX = re.compile(r'[[({] | []}),;:]')
============================= test session starts ==============================
platform linux -- Python 3.7.4, pytest-5.1.0, py-1.8.0, pluggy-0.12.0
rootdir: /build/jsonlines-1.2.0
plugins: cov-2.6.1, pep8-1.0.6
collected 0 items                                                              

============================ no tests ran in 0.01s =============================
builder for '/nix/store/ip3spm2r9bqhg07amb19rasn312kn5ag-python3.7-jsonlines-1.2.0.drv' failed with exit code 5
error: build of '/nix/store/ip3spm2r9bqhg07amb19rasn312kn5ag-python3.7-jsonlines-1.2.0.drv' failed
```
