From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bayesian-optimization: init at 1.0.1
Date: Fri, 14 Feb 2020 06:59:48 +0000
Message-ID: <80017.rc379275759@nixpkgs.nixlore.dev>
In-Reply-To: <80017.patch.c03b4b5e3ce2@nixpkgs.nixlore.dev>
References: <80017@nixpkgs.nixlore.dev> <80017.patch.c03b4b5e3ce2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80017#discussion_r379275759
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bayesian-optimization/default.nix b/pkgs/development/python-modules/bayesian-optimization/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +buildPythonPackage rec {
> +  pname = "bayesian-optimization";
> +  version = "1.0.1";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0j0cwicq6y4bbhpgwppay4cnv347zdmw2lk9k4gl7zn3pl6kkfmp";
> +  };

doesn't include tests, please check out from github:
```
============================ test session starts ==============================
platform linux -- Python 3.7.6, pytest-5.3.5, py-1.8.1, pluggy-0.13.1
rootdir: /build/bayesian-optimization-1.0.1
collected 0 items

============================ no tests ran in 0.01s =============================
```

important for ensuring the package is still validated when bumping dependencies. scikitlearn and scipy are notorious for breaking APIs
