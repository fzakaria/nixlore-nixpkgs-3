From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackage.bleak: init at 0.6.2
Date: Fri, 15 May 2020 16:52:19 +0000
Message-ID: <87886.rc425927707@nixpkgs.nixlore.dev>
In-Reply-To: <87886.patch.2eb247563bac@nixpkgs.nixlore.dev>
References: <87886@nixpkgs.nixlore.dev> <87886.patch.2eb247563bac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87886#discussion_r425927707
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/txdbus/default.nix b/pkgs/development/python-modules/txdbus/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +  version = "1.1.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0z41n1ikpdvk0nm8dbyh6g9bg781q4j6hg2b09b5k4wdqm17zxbg";
> +  };
> +
> +  propagatedBuildInputs = [ six twisted ];


There are no tests included. Please try to checkout from source and check if they have unit tests, and try to run them. Unit tests give a good indication that they package has a high degree of validity and correctness given the python package set.

If tests are not available, then please use `pythonImportsCheck` to import the most important modules. This isn't as good as unit tests, but will usually give a good indication of run-time errors.

```

----------------------------------------------------------------------
Ran 0 tests in 0.000s
```
```suggestion
  propagatedBuildInputs = [ six twisted ];
  pythonImportsCheck = [ "txdbus" ];
```
