From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] pythonPackages.pysmt: init at 0.8.0
Date: Tue, 10 Sep 2019 17:27:42 +0000
Message-ID: <68422.rc322869722@nixpkgs.nixlore.dev>
In-Reply-To: <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
References: <68422@nixpkgs.nixlore.dev> <68422.patch.abf6ed4825a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68422#discussion_r322869722
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysmt/default.nix b/pkgs/development/python-modules/pysmt/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  propagatedBuildInputs = [ six ];
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6ccac89f22052f0b12f3847382efe94d0fbda95f33978af29f4f3aee5ef0e270";
> +  };
> +
> +  # very long tests

it still might be good to include the tests, just do something like:
```
  checkInputs = [ pytest ];
  checkPhase = ''
     pytest -k 'not slow_test' --ignore=tests/file_with_slow_tests.py
  ''
```
