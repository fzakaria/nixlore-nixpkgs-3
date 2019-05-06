From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.loo-py: init at 2017.2
Date: Mon, 06 May 2019 20:07:57 +0000
Message-ID: <59657.rc281339078@nixpkgs.nixlore.dev>
In-Reply-To: <59657.patch.9833f556f724@nixpkgs.nixlore.dev>
References: <59657@nixpkgs.nixlore.dev> <59657.patch.9833f556f724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59657#discussion_r281339078
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/symengine/default.nix b/pkgs/development/python-modules/symengine/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +      --replace "SET(CYTHON_BIN cython" "SET(CYTHON_BIN ${cython}/bin/cython"
> +  '';
> +
> +  buildInputs = [ cython cmake ];
> +
> +  setupPyBuildFlags = [ "--symengine-dir=${symengine}/" ];
> +
> +  # tests fail due to trying to import local "symengine" directory

Ah but if you instead fetch the equivalent source from github:

```
  src = fetchFromGitHub {
    owner = "symengine";
    repo = "symengine.py";
    rev = "v0.3.0";
    sha256 = "1in32wr4dbb78zpi44j8dcldq368mkvi5l7hpw23v4llf2q7cx32";
  };
```

it gives you a script to invoke the tests, and following the way their `.travis.yml` does it, you can:

```
  checkInputs = [ pytest sympy ];
  checkPhase = ''
    mkdir empty
    cd empty
    ${python.interpreter} ../bin/test_python.py
  '';
```

et voila.
