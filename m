From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-anymail: init at 6.1.0
Date: Mon, 12 Aug 2019 21:39:45 +0000
Message-ID: <66350.rc313140717@nixpkgs.nixlore.dev>
In-Reply-To: <66350.patch.43b6ae2bbffa@nixpkgs.nixlore.dev>
References: <66350@nixpkgs.nixlore.dev> <66350.patch.43b6ae2bbffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66350#discussion_r313140717
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +    requests
> +    django
> +    boto3
> +  ];
> +
> +  doCheck = false;

```
  src = fetchFromGitHub {
    owner = "anymail";
    repo = pname;
    rev = "v6.1";
    sha256 = "04jgz3qnsnba18rlqgxyb2g9128pk3ivflnj6695kibxg724fcpv";
  };
```

```
  checkInputs = [ mock ];
  checkPhase = ''
    substituteInPlace setup.py --replace "tests_require=[" "tests_require=[], #"
    export CONTINUOUS_INTEGRATION=1
    export ANYMAIL_SKIP_TESTS="sparkpost"
    ${python.interpreter} setup.py test
  '';
```
